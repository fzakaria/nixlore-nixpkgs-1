From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] python312Packages.eth-abi: 4.1.0 -> 5.1.0
Date: Wed, 18 Sep 2024 08:02:01 +0000
Message-ID: <342749.patch.9732cd60162a@nixpkgs.nixlore.dev>
In-Reply-To: <342749@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749/commits/9732cd60162ac266282ca2b14b7bd55422d40845
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eth-abi/default.nix        | 38 +++++++++----------
 1 file changed, 17 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/eth-abi/default.nix b/pkgs/development/python-modules/eth-abi/default.nix
index 2b5d28056208..b5156b5e535a 100644
--- a/pkgs/development/python-modules/eth-abi/default.nix
+++ b/pkgs/development/python-modules/eth-abi/default.nix
@@ -2,62 +2,58 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
   eth-hash,
   eth-typing,
   eth-utils,
   hypothesis,
   parsimonious,
   pytestCheckHook,
-  pythonOlder,
+  pytest-xdist,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "eth-abi";
-  version = "4.1.0";
-  format = "setuptools";
-  disabled = pythonOlder "3.7";
+  version = "5.1.0";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "eth-abi";
-    rev = "v${version}";
-    hash = "sha256-CGAfu3Ovz2WPJOD+4W2+cOAz+wYvuIyFL333Jw66ozA=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-D3aGMx2oZFttwQ90ouwQbbRelCb2bvyQgvamKweX9Nw=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "parsimonious>=0.9.0,<0.10.0" "parsimonious"
-  '';
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     eth-typing
     eth-utils
     parsimonious
   ];
 
-  # lots of: TypeError: isinstance() arg 2 must be a type or tuple of types
-  doCheck = false;
-
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
+    pytest-xdist
   ] ++ eth-hash.optional-dependencies.pycryptodome;
 
   disabledTests = [
     # boolean list representation changed
     "test_get_abi_strategy_returns_certain_strategies_for_known_type_strings"
-    # hypothesis.errors.Flaky
-    "test_base_equals_has_expected_behavior_for_parsable_types"
-    "test_has_arrlist_has_expected_behavior_for_parsable_types"
-    "test_is_base_tuple_has_expected_behavior_for_parsable_types"
   ];
 
   pythonImportsCheck = [ "eth_abi" ];
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/ethereum/eth-abi/blob/v${version}/docs/release_notes.rst";
     description = "Ethereum ABI utilities";
     homepage = "https://github.com/ethereum/eth-abi";
-    license = licenses.mit;
-    maintainers = [ ];
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.FlorianFranzen ];
   };
 }
