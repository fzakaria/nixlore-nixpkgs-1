From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] python312Packages.dask-glm: fix build
Date: Tue, 11 Feb 2025 06:46:35 +0000
Message-ID: <381082.patch.b8ea2990997c@nixpkgs.nixlore.dev>
In-Reply-To: <381082@nixpkgs.nixlore.dev>
References: <381082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381082/commits/b8ea2990997c1bf7159b6850fed34e3fa7b148b6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dask-glm/default.nix       | 59 ++++++++++---------
 1 file changed, 32 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/dask-glm/default.nix b/pkgs/development/python-modules/dask-glm/default.nix
index 7fbb0359e2ca..97cfa6100313 100644
--- a/pkgs/development/python-modules/dask-glm/default.nix
+++ b/pkgs/development/python-modules/dask-glm/default.nix
@@ -1,34 +1,46 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools-scm,
+
+  # dependencies
   cloudpickle,
-  dask,
   distributed,
-  fetchPypi,
   multipledispatch,
-  pytestCheckHook,
-  pythonOlder,
   scikit-learn,
   scipy,
-  setuptools-scm,
   sparse,
+  dask,
+
+  # tests
+  pytest-xdist,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "dask-glm";
   version = "0.3.2";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-yUelZoZmmKAdeZeK5zIzy16DitXq1ghRQ1gsXpMLmko=";
+  src = fetchFromGitHub {
+    owner = "dask";
+    repo = "dask-glm";
+    tag = version;
+    hash = "sha256-q98QMmw1toashimS16of54cgZgIPqkua3xGD1FZ1nTc=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  # ValueError: The truth value of an empty array is ambiguous. Use `array.size > 0` to check that an array is not empty.
+  postPatch = ''
+    substituteInPlace dask_glm/utils.py \
+      --replace-fail "if arr:" "if (arr is not None) and (arr.size > 0):"
+  '';
+
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     cloudpickle
     distributed
     multipledispatch
@@ -38,31 +50,24 @@ buildPythonPackage rec {
   ] ++ dask.optional-dependencies.array;
 
   nativeCheckInputs = [
-    sparse
+    pytest-xdist
     pytestCheckHook
   ];
 
   pythonImportsCheck = [ "dask_glm" ];
 
-  disabledTestPaths = [
-    # Circular dependency with dask-ml
-    "dask_glm/tests/test_estimators.py"
-    # Test tries to imort an obsolete method
-    "dask_glm/tests/test_utils.py"
-  ];
-
   disabledTests = [
-    # missing fixture with distributed>=2022.8.0
-    "test_determinism_distributed"
+    # ValueError: <class 'bool'> can be computed for one-element arrays only.
+    "test_dot_with_sparse"
   ];
 
   __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
+  meta = {
     description = "Generalized Linear Models with Dask";
     homepage = "https://github.com/dask/dask-glm/";
-    license = licenses.bsd3;
-    maintainers = [ ];
-    maintainers = with maintainers; [ GaetanLepage ];
+    changelog = "https://github.com/dask/dask-glm/releases/tag/${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 }
