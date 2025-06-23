From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python312Packages.pybind11: (WIP) Disable all tests to debug
Date: Mon, 23 Jun 2025 10:45:08 +0000
Message-ID: <419220.patch.8896badbb3a3@nixpkgs.nixlore.dev>
In-Reply-To: <419220@nixpkgs.nixlore.dev>
References: <419220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419220/commits/8896badbb3a31445ed4c262192112c8ae052e9d8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybind11/default.nix       | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
index c3d27bd86231..49c95abc43f8 100644
--- a/pkgs/development/python-modules/pybind11/default.nix
+++ b/pkgs/development/python-modules/pybind11/default.nix
@@ -88,23 +88,23 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTestPaths = [
-    # require dependencies not available in nixpkgs
-    "tests/test_embed/test_trampoline.py"
-    "tests/test_embed/test_interpreter.py"
-    # numpy changed __repr__ output of numpy dtypes
-    "tests/test_numpy_dtypes.py"
-    # no need to test internal packaging
-    "tests/extra_python_package/test_files.py"
-    # tests that try to parse setuptools stdout
-    "tests/extra_setuptools/test_setuphelper.py"
-  ];
+  #disabledTestPaths = [
+  #  # require dependencies not available in nixpkgs
+  #  "tests/test_embed/test_trampoline.py"
+  #  "tests/test_embed/test_interpreter.py"
+  #  # numpy changed __repr__ output of numpy dtypes
+  #  "tests/test_numpy_dtypes.py"
+  #  # no need to test internal packaging
+  #  "tests/extra_python_package/test_files.py"
+  #  # tests that try to parse setuptools stdout
+  #  "tests/extra_setuptools/test_setuphelper.py"
+  #];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # expects KeyError, gets RuntimeError
-    # https://github.com/pybind/pybind11/issues/4243
-    "test_cross_module_exception_translator"
-  ];
+  #disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+  #  # expects KeyError, gets RuntimeError
+  #  # https://github.com/pybind/pybind11/issues/4243
+  #  "test_cross_module_exception_translator"
+  #];
   passthru = {
     # scikit-build-core's tests depend upon pybind11, and hence introduce
     # infinite recursion. To avoid this, we define here a scikit-build-core
