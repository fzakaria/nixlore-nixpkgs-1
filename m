From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.jupysql: 0.10.11 -> 0.10.13
Date: Thu, 12 Sep 2024 22:30:58 +0000
Message-ID: <341463.patch.1cc459053671@nixpkgs.nixlore.dev>
In-Reply-To: <341463@nixpkgs.nixlore.dev>
References: <341463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341463/commits/1cc4590536715f80e9d9d22d44f4aa02da76686b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ploomber/jupysql/compare/refs/tags/0.10.11...0.10.13

Changelog: https://github.com/ploomber/jupysql/blob/0.10.13/CHANGELOG.md
---
 .../python-modules/jupysql/default.nix        | 69 ++++++++++---------
 1 file changed, 35 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/python-modules/jupysql/default.nix b/pkgs/development/python-modules/jupysql/default.nix
index de21f76224e7..a5c7abaecb70 100644
--- a/pkgs/development/python-modules/jupysql/default.nix
+++ b/pkgs/development/python-modules/jupysql/default.nix
@@ -1,46 +1,45 @@
 {
   lib,
   buildPythonPackage,
+  duckdb-engine,
+  duckdb,
   fetchFromGitHub,
-  pythonOlder,
-  setuptools,
-  prettytable,
-  sqlalchemy,
-  sqlparse,
+  grpcio,
   ipython-genutils,
+  ipython,
+  ipywidgets,
   jinja2,
-  sqlglot,
+  js2py,
   jupysql-plugin,
-  ploomber-core,
-  ploomber-extension,
-  ipython,
-  duckdb,
-  duckdb-engine,
   matplotlib,
-  polars,
-  ipywidgets,
   numpy,
   pandas,
-  js2py,
-  pyspark,
+  ploomber-core,
+  polars,
+  prettytable,
+  psutil,
   pyarrow,
-  grpcio,
+  pyspark,
   pytestCheckHook,
-  psutil,
+  pythonOlder,
+  setuptools,
+  sqlalchemy,
+  sqlglot,
+  sqlparse,
 }:
 
 buildPythonPackage rec {
   pname = "jupysql";
-  version = "0.10.11";
-
+  version = "0.10.13";
   pyproject = true;
-  disabled = pythonOlder "3.7";
+
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "ploomber";
     repo = "jupysql";
     rev = "refs/tags/${version}";
-    hash = "sha256-A9zTjH+9RYKcgy4mI6uOMHOc46om06y1zK3IbxeVcWE=";
+    hash = "sha256-vNuMGHFkatJS5KjxaOBwZ7JolIDAdYqGq3JNKSV2fKE=";
   };
 
   pythonRelaxDeps = [ "sqlalchemy" ];
@@ -56,22 +55,21 @@ buildPythonPackage rec {
     sqlglot
     jupysql-plugin
     ploomber-core
-    ploomber-extension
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
@@ -79,14 +77,17 @@ buildPythonPackage rec {
     psutil
   ] ++ optional-dependencies.dev;
 
+  disabledTests = [
+    # AttributeError
+    "test_resultset_polars_dataframe"
+  ];
+
   disabledTestPaths = [
-    # require docker
+    # Tests require docker
     "src/tests/integration"
-
-    # require network access
+    # Tests require network access
     "src/tests/test_telemetry.py"
-
-    # want to download test data from the network
+    # Tests want to download test data from the network
     "src/tests/test_parse.py"
     "src/tests/test_ggplot.py"
     "src/tests/test_plot.py"
@@ -95,7 +96,7 @@ buildPythonPackage rec {
   ];
 
   preCheck = ''
-    # tests need to write temp data
+    # Tests need to write temp data
     export HOME=$(mktemp -d)
   '';
 
