From: "Shaw Vrana" <shaw@vranix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pydot: 2.0.0 -> 3.0.2
Date: Sat, 19 Oct 2024 15:27:00 +0000
Message-ID: <349805.patch.e872feae7623@nixpkgs.nixlore.dev>
In-Reply-To: <349805@nixpkgs.nixlore.dev>
References: <349805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349805/commits/e872feae7623c5b35f9a1c71c6482e47ef811a34
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #349144
---
 .../python-modules/pydot/default.nix          | 39 ++++++++-----------
 1 file changed, 16 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/pydot/default.nix b/pkgs/development/python-modules/pydot/default.nix
index 3cad1aafe06c..594ee6bd5c83 100644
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
 
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-YCRq8hUSP6Bi8hzXkb5n3aI6bygN8J9okZ5jeh5PMjU=";
+    hash = "sha256-kYDaVAtRs6oJ+/gRQLPt++IxXXeOhYmn0KSmnEEzK64=";
   };
 
-  propagatedBuildInputs = [ pyparsing ];
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [ pyparsing ];
 
   nativeCheckInputs = [
     chardet
+    parameterized
     pytestCheckHook
   ];
 
@@ -36,29 +43,15 @@ buildPythonPackage rec {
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
+    changelog = "https://github.com/pydot/pydot/blob/v${version}/ChangeLog";
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
