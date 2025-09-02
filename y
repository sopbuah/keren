<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Simple Calculator</title>
  <style>
    body {
      background: #f4f4f4;
      font-family: Arial, sans-serif;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }
    .calculator {
      background: #222;
      border-radius: 10px;
      box-shadow: 0 0 12px #8882;
      padding: 24px 18px;
      width: 300px;
    }
    .display {
      width: 100%;
      height: 48px;
      background: #111;
      color: #fff;
      text-align: right;
      font-size: 2em;
      border-radius: 6px;
      margin-bottom: 12px;
      padding: 8px 12px;
      box-sizing: border-box;
      overflow-x: auto;
    }
    .buttons {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 10px;
    }
    .button {
      background: #444;
      color: #fff;
      border: none;
      border-radius: 6px;
      font-size: 1.2em;
      padding: 18px;
      cursor: pointer;
      transition: background 0.2s;
    }
    .button:hover {
      background: #666;
    }
    .button.operator {
      background: #ff9500;
      color: #fff;
    }
    .button.operator:hover {
      background: #ffa733;
    }
    .button.equal {
      background: #1abc9c;
      color: #fff;
      grid-column: span 2;
    }
    .button.equal:hover {
      background: #16a085;
    }
    .button.clear {
      background: #e74c3c;
      color: #fff;
    }
    .button.clear:hover {
      background: #c0392b;
    }
  </style>
</head>
<body>
  <div class="calculator">
    <div class="display" id="display">0</div>
    <div class="buttons">
      <button class="button clear" onclick="clearDisplay()">C</button>
      <button class="button" onclick="appendValue('(')">(</button>
      <button class="button" onclick="appendValue(')')">)</button>
      <button class="button operator" onclick="appendValue('/')">÷</button>

      <button class="button" onclick="appendValue('7')">7</button>
      <button class="button" onclick="appendValue('8')">8</button>
      <button class="button" onclick="appendValue('9')">9</button>
      <button class="button operator" onclick="appendValue('*')">×</button>

      <button class="button" onclick="appendValue('4')">4</button>
      <button class="button" onclick="appendValue('5')">5</button>
      <button class="button" onclick="appendValue('6')">6</button>
      <button class="button operator" onclick="appendValue('-')">−</button>

      <button class="button" onclick="appendValue('1')">1</button>
      <button class="button" onclick="appendValue('2')">2</button>
      <button class="button" onclick="appendValue('3')">3</button>
      <button class="button operator" onclick="appendValue('+')">+</button>

      <button class="button" onclick="appendValue('0')">0</button>
      <button class="button" onclick="appendValue('.')">.</button>
      <button class="button equal" onclick="calculateResult()">=</button>
    </div>
  </div>
  <script>
    let display = document.getElementById('display');
    let currentValue = '';

    function appendValue(val) {
      if (currentValue === '0' && val !== '.') {
        currentValue = '';
      }
      currentValue += val;
      updateDisplay();
    }

    function clearDisplay() {
      currentValue = '';
      updateDisplay();
    }

    function calculateResult() {
      try {
        // Evaluate the expression safely
        let result = eval(currentValue);
        currentValue = result.toString();
      } catch {
        currentValue = 'Error';
      }
      updateDisplay();
    }

    function updateDisplay() {
      display.textContent = currentValue || '0';
    }
  </script>
</body>
</html>
```
This single HTML file provides a simple calculator with basic styling and functionality. Just save it as `calculator.html` and open it in your web browser.
