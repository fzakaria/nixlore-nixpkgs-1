From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pymanopt: cleanup, skip failing tests on darwin
Date: Tue, 18 Mar 2025 09:08:44 +0000
Message-ID: <390895.patch.d602c8487a19@nixpkgs.nixlore.dev>
In-Reply-To: <390895@nixpkgs.nixlore.dev>
References: <390895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390895/commits/d602c8487a19b8f0c70971ab4d07fa3776ff5bf9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymanopt/default.nix       | 43 +++++++++++--------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/pymanopt/default.nix b/pkgs/development/python-modules/pymanopt/default.nix
index 20cac6031746..de1408d95b39 100644
--- a/pkgs/development/python-modules/pymanopt/default.nix
+++ b/pkgs/development/python-modules/pymanopt/default.nix
@@ -1,14 +1,23 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   buildPythonPackage,
+
+  # build-system
+  setuptools-scm,
+
+  # dependencies
   numpy,
   scipy,
-  torch,
+
+  # tests
   autograd,
+  jax,
   matplotlib,
   pytestCheckHook,
-  setuptools-scm,
+  tensorflow,
+  torch,
 }:
 
 buildPythonPackage rec {
@@ -24,42 +33,40 @@ buildPythonPackage rec {
   };
 
   preConfigure = ''
-    substituteInPlace pyproject.toml --replace-fail "\"pip==22.3.1\"," ""
+    substituteInPlace pyproject.toml \
+      --replace-fail '"pip==22.3.1",' ""
   '';
 
   build-system = [
     setuptools-scm
   ];
+
   dependencies = [
     numpy
     scipy
-    torch
   ];
+
+  pythonImportsCheck = [ "pymanopt" ];
+
   nativeCheckInputs = [
     autograd
+    jax
     matplotlib
     pytestCheckHook
+    tensorflow
+    torch
   ];
 
-  preCheck = ''
-    substituteInPlace "tests/conftest.py" \
-      --replace-fail "import tensorflow as tf" ""
-    substituteInPlace "tests/conftest.py" \
-      --replace-fail "tf.random.set_seed(seed)" ""
-  '';
-
-  disabledTestPaths = [
-    "tests/test_examples.py"
-    "tests/backends/test_tensorflow.py"
-    "tests/backends/test_jax.py"
-    "tests/test_problem.py"
+  pytestFlagsArray = lib.optionals stdenv.hostPlatform.isDarwin [
+    # FloatingPointError: divide by zero encountered in det
+    "--deselect=tests/manifolds/test_positive_definite.py::TestMultiSpecialHermitianPositiveDefiniteManifold::test_retraction"
+    "--deselect=tests/manifolds/test_positive_definite.py::TestSingleSpecialHermitianPositiveDefiniteManifold::test_retraction"
   ];
 
-  pythonImportsCheck = [ "pymanopt" ];
-
   meta = {
     description = "Python toolbox for optimization on Riemannian manifolds with support for automatic differentiation";
     homepage = "https://www.pymanopt.org/";
+    changelog = "https://github.com/pymanopt/pymanopt/releases/tag/${version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ yl3dy ];
   };
