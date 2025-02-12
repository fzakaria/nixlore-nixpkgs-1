From: "osbm" <osmanfbayram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dicom2nifti: fix build
Date: Wed, 12 Feb 2025 13:27:23 +0000
Message-ID: <381453.patch.14c2350eddc4@nixpkgs.nixlore.dev>
In-Reply-To: <381453@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453/commits/14c2350eddc4be0c1def19d1100b006f4840210c
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dicom2nifti/default.nix    | 58 +++++++++++++------
 1 file changed, 39 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/dicom2nifti/default.nix b/pkgs/development/python-modules/dicom2nifti/default.nix
index 6df9a652fb6f..e9f5721a42a6 100644
--- a/pkgs/development/python-modules/dicom2nifti/default.nix
+++ b/pkgs/development/python-modules/dicom2nifti/default.nix
@@ -1,17 +1,24 @@
 {
-  lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
-  pytestCheckHook,
+  fetchpatch,
+  lib,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   gdcm,
   nibabel,
   numpy,
+  pillow,
   pydicom,
-  pylibjpeg,
-  pylibjpeg-libjpeg,
   scipy,
-  setuptools,
+
+  # tests
+  pylibjpeg-libjpeg,
+  pylibjpeg,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -19,8 +26,6 @@ buildPythonPackage rec {
   version = "2.5.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   # no tests in PyPI dist
   src = fetchFromGitHub {
     owner = "icometrix";
@@ -29,9 +34,25 @@ buildPythonPackage rec {
     hash = "sha256-lPaBKqYO8B138fCgeKH6vpwGQhN3JCOnDj5PgaYfRPA=";
   };
 
+  patches = [
+    # Hotfix for the OverflowError in tests and package usage.
+    # TODO(@osbm): Remove this patch when the upstream is fixed.
+    # https://github.com/icometrix/dicom2nifti/pull/152
+    (fetchpatch {
+      url = "https://github.com/icometrix/dicom2nifti/pull/152/commits/dac9ff492bec6d13157e5712d774ec1ea349abff.patch";
+      name = "fix-integer-scaling.patch";
+      sha256 = "sha256-57t1a55sBasZzR64kUOqKzh+JiUwGWm8xMy8MN6FiaQ=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace tests/test_generic.py --replace-fail "from common" "from dicom2nifti.common"
+    substituteInPlace tests/test_ge.py --replace-fail "import convert_generic" "import dicom2nifti.convert_generic as convert_generic"
+  '';
+
   build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     gdcm
     nibabel
     numpy
@@ -39,24 +60,23 @@ buildPythonPackage rec {
     scipy
   ];
 
-  postPatch = ''
-    substituteInPlace tests/test_generic.py --replace-fail "from common" "from dicom2nifti.common"
-    substituteInPlace tests/test_ge.py --replace-fail "import convert_generic" "import dicom2nifti.convert_generic as convert_generic"
-  '';
+  pythonImportsCheck = [ "dicom2nifti" ];
 
   nativeCheckInputs = [
-    pytestCheckHook
+    pillow
     pylibjpeg
     pylibjpeg-libjpeg
+    pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "dicom2nifti" ];
-
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/icometrix/dicom2nifti";
     description = "Library for converting dicom files to nifti";
     mainProgram = "dicom2nifti";
-    license = licenses.mit;
-    maintainers = with maintainers; [ bcdarwin ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      bcdarwin
+      osbm
+    ];
   };
 }
