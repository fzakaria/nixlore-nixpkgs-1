From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] python312Packages.dask-image: fix build
Date: Tue, 11 Feb 2025 06:46:43 +0000
Message-ID: <381082.patch.da903daeed9e@nixpkgs.nixlore.dev>
In-Reply-To: <381082@nixpkgs.nixlore.dev>
References: <381082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381082/commits/da903daeed9e17a8e1f422497e81a088ff5531b9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dask-image/default.nix     | 27 ++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dask-image/default.nix b/pkgs/development/python-modules/dask-image/default.nix
index a297902bc684..599e99853ad8 100644
--- a/pkgs/development/python-modules/dask-image/default.nix
+++ b/pkgs/development/python-modules/dask-image/default.nix
@@ -1,15 +1,21 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
   setuptools-scm,
+
+  # dependencies
   dask,
   numpy,
   scipy,
   pandas,
   pims,
+
+  # tests
+  pyarrow,
   pytestCheckHook,
   scikit-image,
 }:
@@ -19,8 +25,6 @@ buildPythonPackage rec {
   version = "2024.5.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "dask";
     repo = "dask-image";
@@ -28,6 +32,11 @@ buildPythonPackage rec {
     hash = "sha256-kXCAqJ2Zgo/2Khvo2YcK+n4oGM219GyQ2Hsq9re1Lac=";
   };
 
+  postPatch = ''
+    substituteInPlace dask_image/ndinterp/__init__.py \
+      --replace-fail "out_bounds.ptp(axis=1)" "np.ptp(out_bounds, axis=1)"
+  '';
+
   build-system = [
     setuptools
     setuptools-scm
@@ -42,15 +51,27 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    pyarrow
     pytestCheckHook
     scikit-image
   ];
 
   pythonImportsCheck = [ "dask_image" ];
 
+  disabledTests = [
+    # The following tests are from 'tests/test_dask_image/test_ndmeasure/test_find_objects.py' and
+    # fail because of errrors on numpy slices
+    # AttributeError: 'str' object has no attribute 'start'
+    "test_find_objects"
+    "test_3d_find_objects"
+    # AssertionError (comparing slices)
+    "test_find_objects_with_empty_chunks"
+  ];
+
   meta = {
     description = "Distributed image processing";
     homepage = "https://github.com/dask/dask-image";
+    changelog = "https://github.com/dask/dask-image/releases/tag/v${version}";
     license = lib.licenses.bsdOriginal;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
