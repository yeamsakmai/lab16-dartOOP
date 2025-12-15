// main.dart

// -----------------------------------------------------------------------------
// 0. Mixin (For the SportsCar)
// -----------------------------------------------------------------------------
// Mixin for reusable vehicle behavior like accelerating and braking.
mixin Drivable {
  int currentSpeed = 0;

  void accelerate(int speedIncrease) {
    currentSpeed += speedIncrease;
    print('[Drivable] Accelerating! Current speed: $currentSpeed km/h.');
  }

  void brake() {
    currentSpeed = 0;
    print('[Drivable] Braking! Vehicle has stopped.');
  }
}

// -----------------------------------------------------------------------------
// 1. Hair Clipper (Wahl)
// -----------------------------------------------------------------------------
class HairClipper {
  final String brand = "Wahl";
  final bool isCorded;
  List<double> guardSizes; 
  double oilLevel; 

  HairClipper({required this.isCorded, required this.guardSizes, this.oilLevel = 1.0});

  void turnOn() {
    print('[$brand Clipper] Device is running.');
  }

  void oilBlades(double amount) {
    oilLevel += amount;
    if (oilLevel > 1.0) oilLevel = 1.0;
    print('[$brand Clipper] Blades oiled. Current oil level: ${oilLevel.toStringAsFixed(2)}');
  }
}

// -----------------------------------------------------------------------------
// 2. Backpack (Half Moon)
// -----------------------------------------------------------------------------
class Backpack {
  final String brand = "Half Moon";
  String material;
  int capacityLitres;
  int numberOfCompartments;

  Backpack({this.material = "Polyester", this.capacityLitres = 30, this.numberOfCompartments = 3});

  void openMainCompartment() {
    print('[$brand Backpack] Main compartment zipper opened.');
  }

  bool addItem(String item) {
    print('[$brand Backpack] Added $item.');
    return true;
  }
}

// -----------------------------------------------------------------------------
// 3. Front-Load Washing Machine (LG)
// -----------------------------------------------------------------------------
class WashingMachine {
  final String brand = "LG";
  double capacityKg;
  int currentCycleMinutes;
  bool isDoorLocked;

  WashingMachine({required this.capacityKg, this.currentCycleMinutes = 0, this.isDoorLocked = false});

  void selectWashCycle(String cycle, int durationMinutes) {
    print('[$brand Washer] Selected $cycle cycle, duration: $durationMinutes min.');
    currentCycleMinutes = durationMinutes;
  }

  void start() {
    if (currentCycleMinutes > 0) {
      isDoorLocked = true;
      print('[$brand Washer] Cycle started. Door locked: $isDoorLocked.');
    }
  }

  void pause() {
    print('[$brand Washer] Machine paused.');
  }
}

// -----------------------------------------------------------------------------
// 4. Sheep (Livestock)
// -----------------------------------------------------------------------------
class Sheep {
  String breed;
  double weightKg;
  bool needsShearing;

  Sheep({required this.breed, required this.weightKg, this.needsShearing = true});

  void graze() {
    print('[Sheep] The $breed sheep is happily grazing.');
  }

  bool shear() {
    if (needsShearing) {
      print('[Sheep] Shearing complete! Wool collected.');
      needsShearing = false;
      return true;
    }
    return false;
  }
}

// -----------------------------------------------------------------------------
// 5. Electric Kettle (Premier)
// -----------------------------------------------------------------------------
class ElectricKettle {
  final String brand = "Premier";
  double capacityLitres;
  bool isBoiling;

  ElectricKettle({required this.capacityLitres, this.isBoiling = false});

  void startBoiling() {
    if (!isBoiling) {
      isBoiling = true;
      print('[$brand Kettle] Heating element activated.');
    }
  }

  void autoShutOff() {
    if (isBoiling) {
      isBoiling = false;
      print('[$brand Kettle] Kettle automatically shut off.');
    }
  }
}

// -----------------------------------------------------------------------------
// 6. Sports Car (Maserati MC20) - Uses Drivable Mixin
// -----------------------------------------------------------------------------
class SportsCar with Drivable {
  final String brand;
  final String model;
  final String color;
  bool isEngineOn = false;

  SportsCar({required this.brand, required this.model, required this.color});

  void startEngine() {
    if (!isEngineOn) {
      isEngineOn = true;
      print('[$brand $model] Engine started!');
    }
  }
}

// -----------------------------------------------------------------------------
// Main Function to Run the Code
// -----------------------------------------------------------------------------
void main() {
  print('--- Dart OOP Lab Demonstration ---');
  print('\n--- 1. Hair Clipper (Wahl) ---');
  var homeClipper = HairClipper(isCorded: true, guardSizes: [3, 6, 9, 12]);
  homeClipper.turnOn();
  homeClipper.oilBlades(0.1);

  print('\n--- 2. Backpack (Half Moon) ---');
  var schoolBag = Backpack(capacityLitres: 25, numberOfCompartments: 4);
  schoolBag.openMainCompartment();
  schoolBag.addItem("Laptop");

  print('\n--- 3. Washing Machine (LG) ---');
  var washer = WashingMachine(capacityKg: 8.0);
  washer.selectWashCycle("Delicates", 55);
  washer.start();

  print('\n--- 4. Sheep ---');
  var dolly = Sheep(breed: "Merino", weightKg: 75.5, needsShearing: true);
  dolly.graze();
  dolly.shear();

  print('\n--- 5. Electric Kettle (Premier) ---');
  var travelKettle = ElectricKettle(capacityLitres: 1.5);
  travelKettle.startBoiling();
  travelKettle.autoShutOff();

  print('\n--- 6. Sports Car (Maserati) with Drivable Mixin ---');
  var maserati = SportsCar(brand: "Maserati", model: "MC20", color: "Blue");
  
  // Class method
  maserati.startEngine(); 
  
  // Mixin methods
  maserati.accelerate(80); 
  maserati.accelerate(120);
  maserati.brake();
}