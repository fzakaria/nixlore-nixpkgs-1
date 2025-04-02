From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.typed-ast: 1.5.4 -> 1.5.5
Date: Wed, 02 Apr 2025 09:12:03 +0000
Message-ID: <395426.patch.2fa3e1401375@nixpkgs.nixlore.dev>
In-Reply-To: <395426@nixpkgs.nixlore.dev>
References: <395426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395426/commits/2fa3e14013756c68fccec60993bcac8274b72ccd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python/typed_ast/compare/1.5.4...1.5.5
---
 .../python-modules/typed-ast/default.nix      | 33 +++++++++----------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/typed-ast/default.nix b/pkgs/development/python-modules/typed-ast/default.nix
index 9cf774443302..da5da6112d83 100644
--- a/pkgs/development/python-modules/typed-ast/default.nix
+++ b/pkgs/development/python-modules/typed-ast/default.nix
@@ -1,36 +1,35 @@
 {
   lib,
   buildPythonPackage,
+  pythonAtLeast,
   fetchFromGitHub,
+  setuptools,
   pytest,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "typed-ast";
-  version = "1.5.4";
-  format = "setuptools";
+  version = "1.5.5";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  # error: unknown type name ‘PyFutureFeatures’
+  disabled = pythonAtLeast "3.13";
 
   src = fetchFromGitHub {
     owner = "python";
     repo = "typed_ast";
-    rev = version;
-    hash = "sha256-GRmKw7SRrrIIb61VeB8GLhSKCmLUd54AA+GAf43vor8=";
+    tag = version;
+    hash = "sha256-A/FA6ngu8/bbpKW9coJ7unm9GQezGuDhgBWjOhAxm2o=";
   };
 
-  nativeCheckInputs = [ pytest ];
-
-  checkPhase = ''
-    runHook preCheck
+  build-system = [
+    setuptools
+  ];
 
-    # We can't use pytestCheckHook because that invokes pytest with python -m pytest
-    # which adds the current directory to sys.path at the beginning.
-    # _That_ version of the typed_ast module doesn't have the C extensions we need.
-    pytest
+  nativeCheckInputs = [ pytest ];
 
-    runHook postCheck
+  preCheck = ''
+    rm -rf typed_ast
   '';
 
   pythonImportsCheck = [
@@ -40,10 +39,10 @@ buildPythonPackage rec {
     "typed_ast.conversions"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Python AST modules with type comment support";
     homepage = "https://github.com/python/typed_ast";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
     maintainers = [ ];
   };
 }
