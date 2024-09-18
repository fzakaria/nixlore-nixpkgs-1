From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] python312Packages.eth-utils: 4.0.0 -> 5.0.0
Date: Wed, 18 Sep 2024 08:02:03 +0000
Message-ID: <342749.patch.1f3ff9050131@nixpkgs.nixlore.dev>
In-Reply-To: <342749@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749/commits/1f3ff90501313bc5755e90ab88275f1e65ada966
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eth-utils/default.nix      | 43 +++++++++++++------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/eth-utils/default.nix b/pkgs/development/python-modules/eth-utils/default.nix
index 2167c3e1abdd..19a6cf6b1388 100644
--- a/pkgs/development/python-modules/eth-utils/default.nix
+++ b/pkgs/development/python-modules/eth-utils/default.nix
@@ -1,46 +1,61 @@
 {
   lib,
-  fetchFromGitHub,
   buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch2,
+  isPyPy,
+  pythonOlder,
+  cytoolz,
   eth-hash,
   eth-typing,
-  cytoolz,
   hypothesis,
-  isPyPy,
+  mypy,
   pytestCheckHook,
-  pythonOlder,
+  pytest-xdist,
   setuptools,
   toolz,
 }:
 
 buildPythonPackage rec {
   pname = "eth-utils";
-  version = "4.0.0";
+  version = "5.0.0";
+
   pyproject = true;
-  disabled = pythonOlder "3.6";
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "eth-utils";
-    rev = "v${version}";
-    hash = "sha256-k2pHM1eKPzoGxZlU6yT7bZMv4CCWGaZaSnFHSbT76Zo=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-bBtNdwvg8fY2aWWmBJV07oSGb5rR29aPbAyG9fnO8ic=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  patches = [
+    (fetchpatch2 {
+      # Merged but unreleased: https://github.com/ethereum/eth-utils/pull/284
+      name = "fix-cyclic-dependency.patch";
+      url = "https://github.com/ethereum/eth-utils/commit/c27072b6caf758f02d2eda8b1ee004d772e491dd.patch";
+      hash = "sha256-7gKxRXDZmiWxQxA+OPCB32wS1hoA0ChjGOlRRD281I4=";
+    })
+  ];
+
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     eth-hash
     eth-typing
   ] ++ lib.optional (!isPyPy) cytoolz ++ lib.optional isPyPy toolz;
 
   nativeCheckInputs = [
     hypothesis
+    mypy
     pytestCheckHook
+    pytest-xdist
   ] ++ eth-hash.optional-dependencies.pycryptodome;
 
-  # Removing a poorly written test case from test suite.
-  # TODO work with the upstream
-  disabledTestPaths = [ "tests/functional-utils/test_type_inference.py" ];
+  # side-effect: runs pip online check and is blocked by sandbox
+  disabledTests = [ "test_install_local_wheel" ];
 
   pythonImportsCheck = [ "eth_utils" ];
 
@@ -49,6 +64,6 @@ buildPythonPackage rec {
     description = "Common utility functions for codebases which interact with ethereum";
     homepage = "https://github.com/ethereum/eth-utils";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.FlorianFranzen ];
   };
 }
