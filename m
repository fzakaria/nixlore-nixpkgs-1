From: "Philipp Schuster" <phip1611@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib: init ansi module
Date: Mon, 13 Nov 2023 10:39:39 +0000
Message-ID: <267189.patch.d7304f5d866e@nixpkgs.nixlore.dev>
In-Reply-To: <267189@nixpkgs.nixlore.dev>
References: <267189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267189/commits/d7304f5d866efaa961ab8436886de9f1f645f77b
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lib.ansi module provides a basic set of ANSI escape sequences to
colorize and style text. This will improve usage of styled output from
Nix files (for warnings, errors, ...).
---
 lib/ansi.nix       | 60 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/default.nix    |  1 +
 lib/tests/misc.nix | 16 +++++++++++++
 3 files changed, 77 insertions(+)
 create mode 100644 lib/ansi.nix

diff --git a/lib/ansi.nix b/lib/ansi.nix
new file mode 100644
index 000000000000..0c1ed930b476
--- /dev/null
+++ b/lib/ansi.nix
@@ -0,0 +1,60 @@
+# This exports a basic set of ANSI escape sequences to colorize terminal output.
+
+{ ... }:
+
+let
+  # Escape character. "\e" or similar encodings currently not supported by Nix.
+  esc = "";
+  reset = "${esc}[0m";
+  style = {
+    bold = "${esc}[1m";
+    italic = "${esc}[3m";
+  };
+  colorCode = {
+    black = 0;
+    red = 1;
+    green = 2;
+    yellow = 3;
+    blue = 4;
+    magenta = 5;
+    cyan = 6;
+    white = 7;
+  };
+  color = {
+    fg = builtins.mapAttrs (name: value: "${esc}[3${toString value}m") colorCode;
+    bg = builtins.mapAttrs (name: value: "${esc}[4${toString value}m") colorCode;
+  };
+
+  /*
+    Stylizes a string with ANSI escape sequences.
+
+    Type: stylize :: [String] -> String -> String
+  */
+  stylize =
+    # List of ANSI style attributes.
+    styles:
+    # Text to encapsulate by style.
+    text:
+    let
+      ansiBefore = builtins.concatStringsSep "" styles;
+    in
+    if text == "" then "" else "${ansiBefore}${text}${reset}";
+
+  /*
+    Stylizes a string as bold and red.
+
+    Type: stylizeError :: String -> String
+  */
+  stylizeError = text: stylize [ style.bold color.fg.red ] text;
+
+  /*
+    Stylizes a string as bold and yellow.
+
+    Type: stylizeWarn :: String -> String
+  */
+  stylizeWarn = text: stylize [ style.bold color.fg.yellow ] text;
+in
+{
+  inherit color style reset;
+  inherit stylize stylizeError stylizeWarn;
+}
diff --git a/lib/default.nix b/lib/default.nix
index 63e02882e2c3..1b1f66324aae 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -83,6 +83,7 @@ let
       generators = callLibs ./generators.nix;
 
       # misc
+      ansi = callLibs ./ansi.nix;
       asserts = callLibs ./asserts.nix;
       debug = callLibs ./debug.nix;
       misc = callLibs ./deprecated/misc.nix;
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 0d8377ec6006..8dc5839f5c4c 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -24,6 +24,7 @@ let
   inherit (lib)
     allUnique
     and
+    ansi
     attrNames
     attrsets
     attrsToList
@@ -2908,6 +2909,21 @@ runTests {
       }'';
   };
 
+  # MISC
+
+  testAnsiStylizeEmptyInput = {
+    expr = ansi.stylize [ ansi.style.bold ansi.color.fg.red ] "";
+    expected = "";
+  };
+  testAnsiStylizeError = {
+    expr = ansi.stylizeError "ERROR";
+    expected = "[1m[31mERROR[0m";
+  };
+  testAnsiStylizeWarn = {
+    expr = ansi.stylizeWarn "WARN";
+    expected = "[1m[33mWARN[0m";
+  };
+
   # CLI
 
   testToGNUCommandLine = {
