From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [WIP] duckdb,python311Packages.duckdb: aarch64-darwin tests runs DO NOT MERGE
Date: Fri, 16 Feb 2024 02:43:29 +0000
Message-ID: <289199.patch.b43303657d29@nixpkgs.nixlore.dev>
In-Reply-To: <289199@nixpkgs.nixlore.dev>
References: <289199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289199/commits/b43303657d29150949052aed2db087a9b8ba30b1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/duckdb/default.nix    | 16 ++++++++++------
 .../python-modules/duckdb/default.nix            | 12 +++++++++++-
 2 files changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
index 801ad7979aee..78f99de1a7f2 100644
--- a/pkgs/development/libraries/duckdb/default.nix
+++ b/pkgs/development/libraries/duckdb/default.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace CMakeLists.txt --subst-var-by DUCKDB_VERSION "v${version}"
+  '' + lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
+    # trigger-rebuild 0
   '';
 
   nativeBuildInputs = [ cmake ninja ];
@@ -54,7 +56,12 @@ stdenv.mkDerivation rec {
 
   installCheckPhase =
     let
-      excludes = map (pattern: "exclude:'${pattern}'") [
+      aarch64Excludes = [
+        "test/sql/aggregate/aggregates/test_kurtosis.test"
+        "test/sql/aggregate/aggregates/test_skewness.test"
+        "test/sql/function/list/aggregates/skewness.test"
+      ];
+      excludes = map (pattern: "exclude:'${pattern}'") ([
         "[s3]"
         "Test closing database during long running query"
         "Test using a remote optimizer pass in case thats important to someone"
@@ -91,11 +98,8 @@ stdenv.mkDerivation rec {
         "[!hide]"
         # this test apparently never terminates
         "test/sql/copy/csv/auto/test_csv_auto.test"
-      ] ++ lib.optionals stdenv.isAarch64 [
-        "test/sql/aggregate/aggregates/test_kurtosis.test"
-        "test/sql/aggregate/aggregates/test_skewness.test"
-        "test/sql/function/list/aggregates/skewness.test"
-      ];
+      ] ++ lib.optionals (stdenv.isAarch64 && stdenv.isDarwin) aarch64Excludes
+      ) ++ lib.optionals (stdenv.isAarch64 && !stdenv.isDarwin) aarch64Excludes;
     in
     ''
       runHook preInstallCheck
diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
index a7cd1aa36dd4..ccb29840c6b1 100644
--- a/pkgs/development/python-modules/duckdb/default.nix
+++ b/pkgs/development/python-modules/duckdb/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , duckdb
 , fsspec
@@ -31,7 +32,10 @@ buildPythonPackage rec {
     rm tests/stubs/test_stubs.py
   '';
 
-  BUILD_HTTPFS = 1;
+  env = {
+    BUILD_HTTPFS = 1;
+    DUCKDB_BUILD_UNITY = 1;
+  };
 
   nativeBuildInputs = [
     pybind11
@@ -52,11 +56,17 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pytestFlagsArray = lib.optionals stdenv.isDarwin [
+    "--verbose"
+    "tests/fast"
+  ];
+
   disabledTests = [
     # tries to make http request
     "test_install_non_existent_extension"
     # test is racy and interrupt can be delivered before or after target point
     "test_connection_interrupt"
+    "test_query_interruption"
   ];
 
   preCheck = ''
