import 'dart:math';

void main() {
  print("=== 🐯 Collections ===");
  collectionsPart();

  print("\n=== 🔧 Functions ===");
  functionsPart();

  print("\n=== 🚗 OOP ตอนที่ 1 ===");
  oopPart1();

  print("\n=== 🚀 OOP ตอนที่ 2 ===");
  oopPart2();
}

/* ------------------------- 🐯 PART 1: Collections ------------------------- */
void collectionsPart() {
  // 1
  List<String> animals = ["Tiger", "Lion", "Cat"];
  print(animals[1]); // Lion

  // 2
  animals.add("Dog");
  print(animals); // [Tiger, Lion, Cat, Dog]

  // 3
  print("จำนวนสัตว์ทั้งหมด: ${animals.length}");

  // 4
  Map<String, int> studentScore = {"math": 90, "english": 85};
  print("คะแนนวิชา math: ${studentScore["math"]}");

  // 5
  Set<int> uniqueNumbers = {10, 20, 10, 30, 20};
  print(uniqueNumbers); // {10, 20, 30}

  // 6
  List<String> colors = ["Red", "Green", "Blue"];
  colors.removeAt(1);
  print(colors); // [Red, Blue]

  // 7
  List<int> numbers = [5, 10, 15, 10];
  print("เลข 10 อยู่ที่ index: ${numbers.indexOf(10)}");

  // 8
  List<String> names = <String>["John"];
  // names.add(123); // ❌ Error: ไม่ใช่ String

  // 9
  for (var animal in animals) {
    print("Animal: $animal");
  }

  // 10
  print(studentScore.containsKey("science"));

  // 11
  List<int> listA = [1, 2];
  List<int> listB = [3, 4];
  List<int> combined = [0, ...listA, ...listB, 5];
  print(combined);

  // 12
  bool isPremiumUser = false;
  List<String> features = [
    "Basic Feature",
    if (isPremiumUser) "Premium Feature"
  ];
  print(features);

  // 13
  List<int> original = [1, 2, 3];
  List<int> squares = [for (var n in original) n * n];
  print(squares);

  // 14
  studentScore.forEach((key, value) {
    print("Subject: $key, Score: $value");
  });

  // 15
  print("Set เหลือ 3 ตัว เพราะ Set ไม่เก็บค่าซ้ำครับ");
}

/* ------------------------- 🔧 PART 2: Functions ------------------------- */
void functionsPart() {
  // 1
  void printMyName() => print("เปรม");
  printMyName();

  // 2
  int getCurrentYear() => DateTime.now().year;
  print("ปีปัจจุบัน: ${getCurrentYear()}");

  // 3
  int multiply(int a, int b) => a * b;

  // 4
  void sayGoodbye() => print("Goodbye!");
  sayGoodbye();

  // 5
  print("10 * 5 = ${multiply(10, 5)}");

  // 6
  void showUserDetails({String? name, int? age}) {
    print("Name: $name, Age: $age");
  }

  // 7
  showUserDetails(age: 30, name: "David");

  // 8
  void greet({required String name, String greeting = "Hello"}) {
    print("$greeting, $name");
  }

  greet(name: "Alice");
  greet(name: "Bob", greeting: "Hi");

  // 9
  void showUserDetails2({required String name, int? age}) {
    print("Name: $name, Age: $age");
  }

  // 10
  List<int> nums = [1, 2, 3];
  nums.forEach((n) => print("Number: $n"));

  // 11
  bool isEven(int number) => number % 2 == 0;
  print(isEven(4));
  print(isEven(5));

  // 12
  void logMessage(String message, [String level = "INFO"]) {
    print("[$level] $message");
  }

  logMessage("Error found");
  logMessage("Critical error", "ERROR");

  // 13
  void processNumbers(List<int> list, Function(int) action) {
    for (var n in list) {
      action(n);
    }
  }

  // 14
  void printSquare(int n) => print(n * n);
  processNumbers([1, 2, 3], printSquare);

  // 15
  processNumbers([10, 20], (n) => print("Value: $n"));
}

/* ------------------------- 🚗 PART 3: OOP ตอนที่ 1 ------------------------- */
void oopPart1() {
  // 1-4
  var myCar = Car();
  myCar.color = "Red";
  myCar.year = 2024;
  print(myCar.color);
  myCar.drive();

  // 5
  print("ล้อของรถมีทั้งหมด: ${Car.numberOfWheels}");

  // 6-7
  var myBook = Book("Dart Basics", 200);
  print("หนังสือ: ${myBook.title}, ${myBook.pages} หน้า");

  // 8-9
  print("ผลบวก: ${MathHelper.add(15, 30)}");

  // 10
  var guestUser = User.guest();
  print("Username: ${guestUser.username}");

  // 11
  var c = Circle(5);
  print("พื้นที่วงกลม: ${c.area}");

  // 12–14
  var myAccount = BankAccount();
  myAccount.deposit = 100;
  myAccount.deposit = -50;
  print("ยอดเงินคงเหลือ: ${myAccount.balance}");

  // 15
  var db1 = DatabaseConnection();
  var db2 = DatabaseConnection();
  var db3 = DatabaseConnection();
  print("จำนวนการเชื่อมต่อฐานข้อมูล: ${DatabaseConnection.connectionCount}");
}

/* ------------------------- 🚀 PART 4: OOP ตอนที่ 2 ------------------------- */
void oopPart2() {
  // 1–3
  var myCar = Car2();
  myCar.move();

  // 4
  print(TrafficLight.values);

  // 5
  var bird = Bird();
  bird.fly();

  // 6
  var student = Student("Prem", 123);
  print("Student: ${student.name}, ID: ${student.studentId}");

  // 7–9
  // var db = Database(); ❌ Error: สร้างไม่ได้เพราะเป็น abstract class
  var mysql = MySQLDatabase();
  mysql.connect();

  // 10
  var logger = ConsoleLogger();
  logger.log("System started");

  // 11
  var dog = Dog();
  dog.eat();

  // 12
  print("extends = สืบทอดคุณสมบัติ, implements = สัญญาให้ทำเมธอดที่กำหนดเองทั้งหมด");

  // 13
  var duck = Duck();
  duck.walk();
  duck.swim();

  // 14
  checkLight(TrafficLight.green);

  // 15
  var shape = CircleShape(3, "Blue");
  print("พื้นที่ของวงกลมสี ${shape.color} คือ ${shape.getArea()}");
}

/* ------------------------- 🧱 CLASS DEFINITIONS ------------------------- */

// Car สำหรับ OOP ตอนที่ 1
class Car {
  String? color;
  int? year;

  void drive() => print("Driving the $color car...");

  static const int numberOfWheels = 4;
}

// Book
class Book {
  String title;
  int pages;
  Book(this.title, this.pages);
}

// MathHelper
class MathHelper {
  static int add(int a, int b) => a + b;
}

// User
class User {
  String username;
  User(this.username);
  User.guest() : username = "Guest";
}

// Circle (มี getter)
class Circle {
  double radius;
  Circle(this.radius);
  double get area => pi * radius * radius;
}

// BankAccount
class BankAccount {
  double _balance = 0;

  set deposit(double amount) {
    if (amount > 0) _balance += amount;
  }

  double get balance => _balance;
}

// DatabaseConnection
class DatabaseConnection {
  static int connectionCount = 0;
  DatabaseConnection() {
    connectionCount++;
  }
}

/* --------------------- OOP ตอนที่ 2 ---------------------- */

// Vehicle → Car2
class Vehicle {
  void move() => print("Moving...");
}

class Car2 extends Vehicle {
  @override
  void move() => print("Driving the car...");
}

// Enum
enum TrafficLight { red, yellow, green }

// Mixin Flyer
mixin Flyer {
  void fly() => print("I am flying!");
}

class Bird with Flyer {}

// Person → Student
class Person {
  String name;
  Person(this.name);
}

class Student extends Person {
  int studentId;
  Student(String name, this.studentId) : super(name);
}

// Abstract Class Database
abstract class Database {
  void connect();
}

class MySQLDatabase extends Database {
  @override
  void connect() => print("Connecting to MySQL...");
}

// Interface Logger
class Logger {
  void log(String message) {}
}

class ConsoleLogger implements Logger {
  @override
  void log(String message) => print("LOG: $message");
}

// Animal → Dog
class Animal {
  void eat() => print("Animal is eating.");
}

class Dog extends Animal {
  @override
  void eat() {
    super.eat();
    print("Dog is eating bones.");
  }
}

// Walker, Swimmer, Duck
mixin Walker {
  void walk() => print("Walking...");
}

mixin Swimmer {
  void swim() => print("Swimming...");
}

class Duck with Walker, Swimmer {}

// checkLight function
void checkLight(TrafficLight light) {
  switch (light) {
    case TrafficLight.red:
      print("STOP");
      break;
    case TrafficLight.yellow:
      print("WAIT");
      break;
    case TrafficLight.green:
      print("GO");
      break;
  }
}

// Shape abstract + CircleShape
abstract class Shape {
  String color;
  Shape(this.color);
  double getArea();
}

class CircleShape extends Shape {
  double radius;
  CircleShape(this.radius, String color) : super(color);

  @override
  double getArea() => pi * radius * radius;
}