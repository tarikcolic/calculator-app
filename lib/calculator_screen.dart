import 'package:calculator/button_values.dart';
import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String number1 = ""; 
  String operand = ""; 
  String number2 = ""; 
  
  @override
  Widget build(BuildContext context) {

    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
          Expanded(
            child: SingleChildScrollView(
              reverse: true, // holds the result down near the buttons
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(16),
              
                child: Text("$number1$operand$number2".isEmpty?"0":"$number1$operand$number2", style: const TextStyle(
                  fontSize: 58,
                  fontWeight: FontWeight.bold,
                  ),
                textAlign: TextAlign.end,
                ),
              ),
            ),
          ),
          
          Wrap(
            children: Btn.buttonValues.map((value)=>SizedBox(
              width: value == Btn.n0 ? (screenSize.width/2): (screenSize.width/4),
              height: screenSize.width/5,
              child: buildButton(value)
              ),
              ).toList(),
          )
        ],
        ),
      ),
    );
  }

  void onBtnTap(String value){
    if(value==Btn.del){
      delete();
      return;
    }

    if(value == Btn.clr){
      clearAll();
      return;
    }

    if(value == Btn.per){
      convertToPercentage();
      return;
    }

    if(value==Btn.calculate){
      calculateResult();
      return;
    }

    appendValue(value);
  }

  void calculateResult(){
    if(number1.isEmpty) return;
    if(operand.isEmpty) return;
    if(number2.isEmpty) return;

    double num1 = double.parse(number1);
    double num2 = double.parse(number2);

    var result = 0.0;

    switch (operand) {
      case Btn.add:
        result = num1 + num2;
        break;
      case Btn.subtract:
        result = num1 - num2;
        break;
      case Btn.multiply:
        result = num1 * num2;
        break;
      case Btn.divide:
        result = num1 / num2;
        break;
      default:
    }

    setState(() {
      number1 = "$result";
      if(number1.endsWith(".0")){
        number1 = number1.substring(0, number1.length-2);
      }
      operand = "";
      number2 = "";
    });
  }

  void clearAll(){
    setState(() {
      number1="";
      number2="";
      operand="";
    });
  }

  void convertToPercentage(){
    if(number1.isNotEmpty && operand.isNotEmpty && number2.isNotEmpty){
      calculateResult();
    }
    if(operand.isNotEmpty){
      return;
    }

    final number = double.parse(number1);

    setState(() {
      number1 = "${(number/100)}";
      operand="";
      number2="";
    });
  }

  void delete(){
    if(number2.isNotEmpty){
      number2 = number2.substring(0, number2.length-1);
    }
    else if(operand.isNotEmpty){
      operand="";
    }
    else if(number1.isNotEmpty){
      number1 = number1.substring(0, number1.length-1);
    }
    setState(() {
    });
  }

  void appendValue(value){
  if(value!=Btn.dot && int.tryParse(value)==null){ // non-number characters, i.e. only numbers
      if(operand.isNotEmpty && number2.isNotEmpty){ // operation selected
        calculateResult();
      }
      operand = value;
    }
    else if(number1.isEmpty || operand.isEmpty){
      if(value==Btn.dot && number1.contains(Btn.dot)) return; // 0..
      if(value==Btn.dot && (number1.isEmpty || number1==Btn.n0)) {
        value="0.";
      }
      number1+=value;
    }
    else if(number2.isEmpty || operand.isNotEmpty){
      if(value==Btn.dot && number2.contains(Btn.dot)) return; // 0..
      if(value==Btn.dot && (number2.isEmpty || number2==Btn.n0)) {
        value="0.";
      }
      number2+=value;
    }

    setState(() {
    });
  }

  Widget buildButton(value){
    return Padding(
      padding: const EdgeInsets.all(3.0),
      child: Material(
        clipBehavior: Clip.hardEdge,
        color: getButtonColor(value),
        shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: BorderSide(color: const Color.fromARGB(221, 227, 227, 227)),
        ),
        child: InkWell(
          onTap: () => onBtnTap(value),
          child: Center(
            child: Text(value, style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 20,
            ),)
          )
        ),
      ),
    );
  }

  Color getButtonColor(value){
    return [Btn.del, Btn.clr].contains(value)?Colors.redAccent:[Btn.per, Btn.multiply, Btn.divide, Btn.subtract, Btn.add].contains(value)?Colors.orangeAccent:[Btn.calculate].contains(value)?const Color.fromARGB(255, 255, 255, 91):Colors.white70;
  }
}
