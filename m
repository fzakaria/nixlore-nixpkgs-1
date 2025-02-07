From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] python312Packages.sparse: cleanup & mark as broken on aarch64-linux
Date: Fri, 07 Feb 2025 10:59:02 +0000
Message-ID: <380052.patch.f4fd33f95e10@nixpkgs.nixlore.dev>
In-Reply-To: <380052@nixpkgs.nixlore.dev>
References: <380052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380052/commits/f4fd33f95e10a48d18374114444e9b5467e1da47
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sparse/default.nix         | 53 ++++++++++---------
 1 file changed, 27 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/sparse/default.nix b/pkgs/development/python-modules/sparse/default.nix
index 215b826b477d..81e567f46ec4 100644
--- a/pkgs/development/python-modules/sparse/default.nix
+++ b/pkgs/development/python-modules/sparse/default.nix
@@ -1,15 +1,21 @@
 {
   lib,
   buildPythonPackage,
-  dask,
-  fetchPypi,
-  numba,
-  numpy,
-  pytest7CheckHook,
-  pythonOlder,
+  fetchFromGitHub,
+
+  # build-system
   setuptools,
   setuptools-scm,
+
+  # dependencies
+  numba,
+  numpy,
   scipy,
+
+  # tests
+  dask,
+  pytest-cov-stub,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -17,18 +23,13 @@ buildPythonPackage rec {
   version = "0.15.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-THbODJb1zVwxt+eeZQ8AIkJMKxbwXxAEnpxjge5L4mY=";
+  src = fetchFromGitHub {
+    owner = "pydata";
+    repo = "sparse";
+    tag = version;
+    hash = "sha256-W4rcq7G/bQsT9oTLieOzWNst5LnIAelRMbm+uUPeQgs=";
   };
 
-  postPatch = ''
-    substituteInPlace pytest.ini \
-      --replace-fail "--cov-report term-missing --cov-report html --cov-report=xml --cov-report=term --cov sparse --cov-config .coveragerc --junitxml=junit/test-results.xml" ""
-  '';
-
   build-system = [
     setuptools
     setuptools-scm
@@ -42,23 +43,23 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     dask
-    pytest7CheckHook
+    pytest-cov-stub
+    pytestCheckHook
   ];
 
   pythonImportsCheck = [ "sparse" ];
 
-  pytestFlagsArray = [
-    "-W"
-    "ignore::pytest.PytestRemovedIn8Warning"
-  ];
-
-  meta = with lib; {
+  meta = {
     description = "Sparse n-dimensional arrays computations";
     homepage = "https://sparse.pydata.org/";
     changelog = "https://sparse.pydata.org/en/stable/changelog.html";
     downloadPage = "https://github.com/pydata/sparse/releases/tag/${version}";
-    license = licenses.bsd3;
-    maintainers = [ ];
-    maintainers = with maintainers; [ GaetanLepage ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    badPlatforms = [
+      # Most tests fail with: Fatal Python error: Segmentation fault
+      # numba/typed/typedlist.py", line 344 in append
+      "aarch64-linux"
+    ];
   };
 }
