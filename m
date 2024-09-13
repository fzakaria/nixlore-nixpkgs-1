From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.jupysql: 0.10.11 -> 0.10.13
Date: Fri, 13 Sep 2024 15:30:06 +0000
Message-ID: <341606.patch.cb5f3245f624@nixpkgs.nixlore.dev>
In-Reply-To: <341606@nixpkgs.nixlore.dev>
References: <341606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341606/commits/cb5f3245f62477e53e71b0d73d84b7351fc1301e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ploomber/jupysql/compare/refs/tags/0.10.11...0.10.13

Changelog: https://github.com/ploomber/jupysql/blob/0.10.13/CHANGELOG.md
---
 .../python-modules/jupysql/default.nix        | 67 +++++++++++--------
 1 file changed, 38 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/jupysql/default.nix b/pkgs/development/python-modules/jupysql/default.nix
index de21f76224e7..ec9f51237679 100644
--- a/pkgs/development/python-modules/jupysql/default.nix
+++ b/pkgs/development/python-modules/jupysql/default.nix
@@ -2,45 +2,50 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+
+  # build-system
   setuptools,
-  prettytable,
-  sqlalchemy,
-  sqlparse,
+
+  # dependencies
   ipython-genutils,
   jinja2,
-  sqlglot,
   jupysql-plugin,
   ploomber-core,
-  ploomber-extension,
-  ipython,
+  prettytable,
+  sqlalchemy,
+  sqlglot,
+  sqlparse,
+
+  # optional-dependencies
   duckdb,
   duckdb-engine,
-  matplotlib,
-  polars,
+  grpcio,
+  ipython,
   ipywidgets,
+  js2py,
+  matplotlib,
   numpy,
   pandas,
-  js2py,
-  pyspark,
+  polars,
   pyarrow,
-  grpcio,
+  pyspark,
+
+  # tests
   pytestCheckHook,
   psutil,
 }:
 
 buildPythonPackage rec {
   pname = "jupysql";
-  version = "0.10.11";
+  version = "0.10.13";
 
   pyproject = true;
-  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "ploomber";
     repo = "jupysql";
     rev = "refs/tags/${version}";
-    hash = "sha256-A9zTjH+9RYKcgy4mI6uOMHOc46om06y1zK3IbxeVcWE=";
+    hash = "sha256-vNuMGHFkatJS5KjxaOBwZ7JolIDAdYqGq3JNKSV2fKE=";
   };
 
   pythonRelaxDeps = [ "sqlalchemy" ];
@@ -48,30 +53,29 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    prettytable
-    sqlalchemy
-    sqlparse
     ipython-genutils
     jinja2
-    sqlglot
     jupysql-plugin
     ploomber-core
-    ploomber-extension
+    prettytable
+    sqlalchemy
+    sqlglot
+    sqlparse
   ];
 
   optional-dependencies.dev = [
-    ipython
     duckdb
     duckdb-engine
-    matplotlib
-    polars
+    grpcio
+    ipython
     ipywidgets
+    js2py
+    matplotlib
     numpy
     pandas
-    js2py
-    pyspark
+    polars
     pyarrow
-    grpcio
+    pyspark
   ];
 
   nativeCheckInputs = [
@@ -79,6 +83,11 @@ buildPythonPackage rec {
     psutil
   ] ++ optional-dependencies.dev;
 
+  disabledTests = [
+    # AttributeError: 'DataFrame' object has no attribute 'frame_equal'
+    "test_resultset_polars_dataframe"
+  ];
+
   disabledTestPaths = [
     # require docker
     "src/tests/integration"
@@ -101,11 +110,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "sql" ];
 
-  meta = with lib; {
+  meta = {
     description = "Better SQL in Jupyter";
     homepage = "https://github.com/ploomber/jupysql";
     changelog = "https://github.com/ploomber/jupysql/blob/${version}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ pacien ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pacien ];
   };
 }
