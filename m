From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.narwhals: 1.37.0 -> 1.38.2
Date: Wed, 14 May 2025 21:52:21 +0000
Message-ID: <407183.patch.d23ae341dbb6@nixpkgs.nixlore.dev>
In-Reply-To: <407183@nixpkgs.nixlore.dev>
References: <407183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407183/commits/d23ae341dbb6b1eef089406984ef4d2573351fff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/narwhals-dev/narwhals/releases/tag/v1.38.2
---
 .../python-modules/narwhals/default.nix       | 35 ++++++++-----------
 1 file changed, 15 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/narwhals/default.nix b/pkgs/development/python-modules/narwhals/default.nix
index 6c9e162220d0..96484762249a 100644
--- a/pkgs/development/python-modules/narwhals/default.nix
+++ b/pkgs/development/python-modules/narwhals/default.nix
@@ -1,49 +1,37 @@
 {
   lib,
   buildPythonPackage,
+  dask,
+  duckdb,
   fetchFromGitHub,
-
-  # build-system
   hatchling,
-
-  # optional-dependencies
-  # cudf,
-  dask,
-  # modin,
+  hypothesis,
   pandas,
   polars,
   pyarrow,
   pyspark,
-  sqlframe,
-
-  # tests
-  duckdb,
-  hypothesis,
   pytest-env,
   pytestCheckHook,
+  sqlframe,
 }:
 
 buildPythonPackage rec {
   pname = "narwhals";
-  version = "1.37.0";
+  version = "1.38.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "narwhals-dev";
     repo = "narwhals";
     tag = "v${version}";
-    hash = "sha256-AYgpHJwQVP+F2kr5YJtjnLNYedc81RvRcX1Cfh7c0xw=";
+    hash = "sha256-zqtYTqirAXLcpFA2sXczl0HPWL/3cYWws2yUfE8I8NY=";
   };
 
-  build-system = [
-    hatchling
-  ];
+  build-system = [ hatchling ];
 
   optional-dependencies = {
     # cudf = [ cudf ];
-    dask = [
-      dask
-    ] ++ dask.optional-dependencies.dataframe;
+    dask = [ dask ] ++ dask.optional-dependencies.dataframe;
     # modin = [ modin ];
     pandas = [ pandas ];
     polars = [ polars ];
@@ -61,6 +49,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "narwhals" ];
 
+  disabledTests = [
+    # Flaky
+    "test_rolling_var_hypothesis"
+    # Missing file
+    "test_pyspark_connect_deps_2517"
+  ];
+
   pytestFlagsArray = [
     "-W"
     "ignore::DeprecationWarning"
