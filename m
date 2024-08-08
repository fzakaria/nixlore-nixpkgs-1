From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-fx fails at runtime (import stage)
Date: Thu, 08 Aug 2024 13:18:46 +0000
Message-ID: <333173.c2275806288@nixpkgs.nixlore.dev>
In-Reply-To: <333173@nixpkgs.nixlore.dev>
References: <333173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333173#issuecomment-2275806288
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I poked around and I don't think that's the same issue at all. (It's the same cause, an old generated file is lying around, but it's a different old generated file.)

The [python-fx](https://github.com/NixOS/nixpkgs/blob/7b81395d99201e90e73b873f2609ca7e7b255db5/pkgs/development/python-modules/python-fx/default.nix#L46-L47) prePatch is pretty fishy, it first removes the antlr-related files and then invokes antlr.

Fixing that runs into a few type errors, which can be fixed:
```diff
diff --git a/pkgs/development/python-modules/python-fx/default.nix b/pkgs/development/python-modules/python-fx/default.nix
index b3a15ff913ca..2200d01d9e9a 100644
--- a/pkgs/development/python-modules/python-fx/default.nix
+++ b/pkgs/development/python-modules/python-fx/default.nix
@@ -43,8 +43,12 @@ buildPythonPackage rec {
   };

   postPatch = ''
-    rm src/pyfx/model/common/jsonpath/*.{g4,interp,tokens}
-    antlr -Dlanguage=Python3 -visitor -o src/pyfx/model/common/jsonpath/ *.g4
+    antlr -Dlanguage=Python3 -visitor src/pyfx/model/common/jsonpath/*.g4
+    substituteInPlace src/pyfx/model/autocomplete/autocomplete_listener.py --replace-fail \
+      "from ..common.jsonpath import JSONPathLexer, JSONPathParser, JSONPathListener" \
+      $'from ..common.jsonpath.JSONPathLexer import JSONPathLexer\nfrom ..common.jsonpath.JSONPathParser import JSONPathParser\nfrom ..common.jsonpath.JSONPathListener import JSONPathListener\n'
+    substituteInPlace src/pyfx/view/common/selectable_text.py --replace-warn '@overrides' ""
+    substituteInPlace src/pyfx/view/common/frame.py --replace-warn '@overrides' ""
   '';

   pythonRelaxDeps = true;
@@ -81,13 +85,9 @@ buildPythonPackage rec {
     parameterized
   ];

-  # antlr4 issue prevents us from running the tests
-  # https://github.com/antlr/antlr4/issues/4041
-  doCheck = false;
-
-  # pythonImportsCheck = [
-  #   "pyfx"
-  # ];
+  pythonImportsCheck = [
+    "pyfx"
+  ];

   meta = with lib; {
     description = "Module to view JSON in a TUI";
```

Now you'd think those type errors are due to the new antler version, but that's only partially true? Downgrading still requires some patching.
```diff
diff --git a/pkgs/development/python-modules/python-fx/default.nix b/pkgs/development/python-modules/python-fx/default.nix
index b3a15ff913ca..fe4360bb8f53 100644
--- a/pkgs/development/python-modules/python-fx/default.nix
+++ b/pkgs/development/python-modules/python-fx/default.nix
@@ -18,7 +18,7 @@
   pyperclip,
   pytestCheckHook,
   pythonOlder,
-  antlr4,
+  antlr4_8,
   pyyaml,
   setuptools,
   six,
@@ -26,9 +26,16 @@
   parameterized,
   wcwidth,
   yamale,
-}:
+}: let

-buildPythonPackage rec {
+  antlr4-python3-runtime' = antlr4-python3-runtime.override { antlr4 = antlr4_8; };
+  antlr4-python3-runtime'' = antlr4-python3-runtime'.overrideAttrs {
+    postPatch = "";
+    prePatch = "mkdir tests; touch tests/run.py;";
+    doCheck = false;
+  };
+
+in buildPythonPackage rec {
   pname = "python-fx";
   version = "0.3.1";
   format = "setuptools";
@@ -43,19 +50,19 @@ buildPythonPackage rec {
   };

   postPatch = ''
-    rm src/pyfx/model/common/jsonpath/*.{g4,interp,tokens}
-    antlr -Dlanguage=Python3 -visitor -o src/pyfx/model/common/jsonpath/ *.g4
+    substituteInPlace src/pyfx/view/common/selectable_text.py --replace-warn '@overrides' ""
+    substituteInPlace src/pyfx/view/common/frame.py --replace-warn '@overrides' ""
   '';

   pythonRelaxDeps = true;

   nativeBuildInputs = [
-    antlr4
+    antlr4_8
     setuptools
   ];

   propagatedBuildInputs = [
-    antlr4-python3-runtime
+    antlr4-python3-runtime''
     asciimatics
     click
     dacite
```

If I have time I'll submit a PR fixing this, but just patching out the type checks from the `@overrides` feels wrong, so I might consult with upstream first.
