From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opshin: 0.24.1 -> 0.24.2
Date: Fri, 30 May 2025 19:32:21 +0000
Message-ID: <402433.r2882334532@nixpkgs.nixlore.dev>
In-Reply-To: <402433@nixpkgs.nixlore.dev>
References: <402433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402433#pullrequestreview-2882334532
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One option is to override the python package set when building opshin, and leave some of the libraries broken when not overridden

:clipboard: proposed patch
```patch
diff --git a/pkgs/by-name/op/opshin/package.nix b/pkgs/by-name/op/opshin/package.nix
index 1c6cf1383461..b5c8c8fcce65 100644
--- a/pkgs/by-name/op/opshin/package.nix
+++ b/pkgs/by-name/op/opshin/package.nix
@@ -4,7 +4,18 @@
   python3,
 }:

-python3.pkgs.buildPythonApplication rec {
+let
+  python3' = python3.override {
+    self = python3;
+    packageOverrides = (
+      final: prev: {
+        cbor2 = prev.cbor2WithoutCExtensions;
+      }
+    );
+  };
+in
+
+python3'.pkgs.buildPythonApplication rec {
   pname = "opshin";
   version = "0.24.2";

@@ -17,7 +28,7 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-L0vWEXlghXssT9oUw5AYG3/4ALoB/NH90JV8Kdl2n30=";
   };

-  propagatedBuildInputs = with python3.pkgs; [
+  propagatedBuildInputs = with python3'.pkgs; [
     setuptools
     poetry-core
     uplc
diff --git a/pkgs/development/python-modules/cbor2/default.nix b/pkgs/development/python-modules/cbor2/default.nix
index 0881148d70cb..a9fd9152666e 100644
--- a/pkgs/development/python-modules/cbor2/default.nix
+++ b/pkgs/development/python-modules/cbor2/default.nix
@@ -45,6 +45,10 @@ buildPythonPackage rec {
     CBOR2_BUILD_C_EXTENSION = "0";
   };

+  passthru = {
+    inherit withCExtensions;
+  };
+
   meta = with lib; {
     changelog = "https://github.com/agronholm/cbor2/releases/tag/${version}";
     description = "Python CBOR (de)serializer with extensive tag support";
diff --git a/pkgs/development/python-modules/pycardano/default.nix b/pkgs/development/python-modules/pycardano/default.nix
index 70289abd3872..66922abe36e4 100644
--- a/pkgs/development/python-modules/pycardano/default.nix
+++ b/pkgs/development/python-modules/pycardano/default.nix
@@ -6,9 +6,7 @@
   # Python deps
   blockfrost-python,
   cachetools,
-  # https://github.com/Python-Cardano/pycardano/blob/v0.13.2/Makefile#L26-L39
-  # If we do not do it then tests fail due to differences in used sized vs unsized arrays
-  cbor2WithoutCExtensions,
+  cbor2,
   cose,
   docker,
   ecpy,
@@ -27,7 +25,7 @@
 }:

 let
-  cose_0_9_dev8 = (cose.override { cbor2 = cbor2WithoutCExtensions; }).overridePythonAttrs (old: rec {
+  cose_0_9_dev8 = (cose.override { inherit cbor2; }).overridePythonAttrs (old: rec {
     version = "0.9.dev8";
     src = (
       old.src.override {
@@ -57,7 +55,7 @@ buildPythonPackage rec {
   dependencies = [
     blockfrost-python
     cachetools
-    cbor2WithoutCExtensions
+    cbor2
     cose_0_9_dev8
     docker
     ecpy
@@ -90,5 +88,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/Python-Cardano/pycardano";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ t4ccer ];
+    # https://github.com/Python-Cardano/pycardano/blob/v0.13.2/Makefile#L26-L39
+    # cbor2 with C extensions fail tests due to differences in used sized vs unsized arrays
+    # more info: https://github.com/NixOS/nixpkgs/pull/402433#issuecomment-2916520286
+    broken = cbor2.withCExtensions; # consider overriding cbor2 with cbor2WithoutCExtensions
   };
 }
diff --git a/pkgs/development/python-modules/uplc/default.nix b/pkgs/development/python-modules/uplc/default.nix
index c7b0fd915ea4..a2a236a5843f 100644
--- a/pkgs/development/python-modules/uplc/default.nix
+++ b/pkgs/development/python-modules/uplc/default.nix
@@ -8,9 +8,11 @@
   setuptools,
   poetry-core,
   frozendict,
+  cbor2,
   cbor2WithoutCExtensions,
   rply,
   pycardano,
+  uplc,
 }:

 buildPythonPackage rec {
@@ -37,13 +39,17 @@ buildPythonPackage rec {
     python-secp256k1-cardano
   ];

-  # Use cbor2 without C extensions
-  postPatch = ''
+  # Support cbor2 without C extensions
+  postPatch = lib.optionalString (!cbor2.withCExtensions) ''
     substituteInPlace uplc/ast.py --replace-fail 'from _cbor2' 'from cbor2'
   '';

   pythonImportsCheck = [ "uplc" ];

+  passthru.tests.withoutCExtensions = uplc.override {
+    cbor2 = cbor2WithoutCExtensions;
+  };
+
   meta = with lib; {
     description = "Python implementation of untyped plutus language core";
     homepage = "https://github.com/OpShin/uplc";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dec498062728..553dec1d3917 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2282,7 +2282,7 @@ self: super: with self; {

   cbor2 = callPackage ../development/python-modules/cbor2 { };

-  cbor2WithoutCExtensions = self.cbor2.override { withCExtensions = false; };
+  cbor2WithoutCExtensions = callPackage ../development/python-modules/cbor2 { withCExtensions = false; };

   cccolutils = callPackage ../development/python-modules/cccolutils { krb5-c = pkgs.krb5; };

```
_How to apply (pick one):_

a. `curl -L "https://gist.github.com/pbsds/a20738d8c7fe1facec26cef993fa0ed0/raw" | git apply`
b. copy the patch above, run `git apply`, paste (typically `ctrl-shift-v`), press enter, then end the input with `ctrl-d`
