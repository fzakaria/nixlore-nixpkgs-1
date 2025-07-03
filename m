From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tiledb: fix build
Date: Thu, 03 Jul 2025 15:31:46 +0000
Message-ID: <422124.patch.31704383c1c0@nixpkgs.nixlore.dev>
In-Reply-To: <422124@nixpkgs.nixlore.dev>
References: <422124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422124/commits/31704383c1c064ea54117ec0409dd99b3901f705
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build process:
* switch to pyproject
* remove unnecessary patching
* switch to pytest in tests
---
 .../python-modules/tiledb/default.nix         | 48 +++++++++----------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/tiledb/default.nix b/pkgs/development/python-modules/tiledb/default.nix
index d43419139032..04383797afb9 100644
--- a/pkgs/development/python-modules/tiledb/default.nix
+++ b/pkgs/development/python-modules/tiledb/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python,
   buildPythonPackage,
   fetchFromGitHub,
@@ -12,12 +13,19 @@
   setuptools-scm,
   psutil,
   pandas,
+  cmake,
+  ninja,
+  scikit-build-core,
+  packaging,
+  pytest,
+  hypothesis,
+  pyarrow,
 }:
 
 buildPythonPackage rec {
   pname = "tiledb";
   version = "0.34.2";
-  format = "setuptools";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "TileDB-Inc";
@@ -26,58 +34,50 @@ buildPythonPackage rec {
     hash = "sha256-EXRrWp/2sMn7DCzgXk5L0692rhGtQZwWpVWYnfrxmGA=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     cython
     pybind11
     setuptools-scm
+    scikit-build-core
+    packaging
+    cmake
+    ninja
   ];
 
   buildInputs = [ tiledb ];
 
   propagatedBuildInputs = [
     numpy
-    wheel # No idea why but it is listed
   ];
 
   nativeCheckInputs = [
     psutil
     # optional
     pandas
+    pytest
+    hypothesis
+    pyarrow
   ];
 
   TILEDB_PATH = tiledb;
 
   disabled = !isPy3k; # Not bothering with python2 anymore
 
-  postPatch = ''
-    # Hardcode path to shared object
-    substituteInPlace tiledb/__init__.py --replace \
-      'os.path.join(lib_dir, lib_name)' 'os.path.join("${tiledb}/lib", lib_name)'
-
-    # Disable failing test
-    substituteInPlace tiledb/tests/test_examples.py --replace \
-      "test_docs" "dont_test_docs"
-    # these tests don't always fail
-    substituteInPlace tiledb/tests/test_libtiledb.py --replace \
-      "test_varlen_write_int_subarray" "dont_test_varlen_write_int_subarray" \
-      --replace "test_memory_cleanup" "dont_test_memory_cleanup" \
-      --replace "test_ctx_thread_cleanup" "dont_test_ctx_thread_cleanup"
-    substituteInPlace tiledb/tests/test_metadata.py --replace \
-      "test_metadata_consecutive" "dont_test_metadata_consecutive"
-  '';
+  dontUseCmakeConfigure = true;
 
+  # We have to run pytest from a diffferent directory to force it to import tiledb from $out
+  # otherwise it cannot be imported because extension modules are not compiled in sources
   checkPhase = ''
     pushd "$TMPDIR"
-    ${python.interpreter} -m unittest tiledb.tests.all.suite_test
+    ${python.interpreter} -m pytest --pyargs tiledb${lib.optionalString stdenv.isDarwin " -k 'not test_ctx_thread_cleanup and not test_array'"}
     popd
   '';
+
   pythonImportsCheck = [ "tiledb" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python interface to the TileDB storage manager";
     homepage = "https://github.com/TileDB-Inc/TileDB-Py";
-    license = licenses.mit;
-    # tiledb/core.cc:556:30: error: ‘struct std::array<long unsigned int, 2>’ has no member named ‘second’
-    broken = true;
+    license = lib.licenses.mit;
   };
 }
