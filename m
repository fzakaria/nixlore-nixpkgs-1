From: "Shaw Vrana" <shaw@vranix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pydot: 2.0.0 -> 3.0.2
Date: Wed, 16 Oct 2024 23:59:36 +0000
Message-ID: <349165.patch.eea166ce530e@nixpkgs.nixlore.dev>
In-Reply-To: <349165@nixpkgs.nixlore.dev>
References: <349165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349165/commits/eea166ce530e6b363ae8e3671a1b58cc49d69d8b
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #349144
---
 .../python-modules/pydot/default.nix          | 34 +++++++------------
 1 file changed, 13 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/pydot/default.nix b/pkgs/development/python-modules/pydot/default.nix
index 3cad1aafe06c..282fb753587f 100644
--- a/pkgs/development/python-modules/pydot/default.nix
+++ b/pkgs/development/python-modules/pydot/default.nix
@@ -2,30 +2,37 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   substituteAll,
   graphviz,
   pytestCheckHook,
   chardet,
+  parameterized,
   pythonOlder,
   pyparsing,
 }:
 
 buildPythonPackage rec {
   pname = "pydot";
-  version = "2.0.0";
-  format = "setuptools";
+  version = "3.0.2";
+  pyproject = true;
 
   disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-YCRq8hUSP6Bi8hzXkb5n3aI6bygN8J9okZ5jeh5PMjU=";
+    hash = "sha256-kYDaVAtRs6oJ+/gRQLPt++IxXXeOhYmn0KSmnEEzK64=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [ pyparsing ];
 
   nativeCheckInputs = [
     chardet
+    parameterized
     pytestCheckHook
   ];
 
@@ -36,29 +43,14 @@ buildPythonPackage rec {
     })
   ];
 
-  postPatch = ''
-    # test_graphviz_regression_tests also fails upstream: https://github.com/pydot/pydot/pull/198
-    substituteInPlace test/pydot_unittest.py \
-      --replace "test_graphviz_regression_tests" "no_test_graphviz_regression_tests" \
-    # Patch path for pytestCheckHook
-    substituteInPlace test/pydot_unittest.py \
-      --replace "shapefile_dir = os.path.join(test_dir, 'from-past-to-future')" "shapefile_dir = 'test/from-past-to-future'" \
-      --replace "path = os.path.join(test_dir, TESTS_DIR_1)" "path = os.path.join('test/', TESTS_DIR_1)"
-  '';
-
-  pytestFlagsArray = [ "test/pydot_unittest.py" ];
-
-  disabledTests = [
-    # broken, fixed after 2.0.0
-    "test_graph_with_shapefiles"
-  ];
+  pytestFlagsArray = [ "test/test_pydot.py" ];
 
   pythonImportsCheck = [ "pydot" ];
 
-  meta = with lib; {
+  meta = {
     description = "Allows to create both directed and non directed graphs from Python";
     homepage = "https://github.com/erocarrera/pydot";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
