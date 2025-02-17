From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python312Packaegs.pydicom: cleanup & mark as broken on darwin
Date: Mon, 17 Feb 2025 09:41:39 +0000
Message-ID: <382788.patch.a795c06ab7e9@nixpkgs.nixlore.dev>
In-Reply-To: <382788@nixpkgs.nixlore.dev>
References: <382788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382788/commits/a795c06ab7e9c66d5ec7c7377ce6649968604b2b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydicom/default.nix        | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
index 13fbb8e4d0d5..f1c42f7579c9 100644
--- a/pkgs/development/python-modules/pydicom/default.nix
+++ b/pkgs/development/python-modules/pydicom/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   flit-core,
   numpy,
   pytestCheckHook,
@@ -11,8 +10,8 @@
   # optional/test dependencies
   gdcm,
   pillow,
-  pylibjpeg,
   pylibjpeg-libjpeg,
+  writableTmpDirAsHomeHook,
 }:
 let
   # Pydicom needs pydicom-data to run some tests. If these files aren't downloaded
@@ -29,8 +28,6 @@ buildPythonPackage rec {
   version = "3.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "pydicom";
     repo = "pydicom";
@@ -55,13 +52,15 @@ buildPythonPackage rec {
     ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.pixeldata;
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ] ++ optional-dependencies.pixeldata;
 
   # Setting $HOME to prevent pytest to try to create a folder inside
   # /homeless-shelter which is read-only.
   # Linking pydicom-data dicom files to $HOME/.pydicom/data
   preCheck = ''
-    export HOME=$TMP/test-home
     mkdir -p $HOME/.pydicom/
     ln -s ${test_data}/data_store/data $HOME/.pydicom/data
   '';
@@ -90,12 +89,20 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pydicom" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python package for working with DICOM files";
     mainProgram = "pydicom";
     homepage = "https://pydicom.github.io";
     changelog = "https://github.com/pydicom/pydicom/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ bcdarwin ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    badPlatforms = [
+      # > 200 tests are failing with errors like:
+      # AttributeError: 'FileDataset' object has no attribute 'BitsStored'
+      # AttributeError: 'FileDataset' object has no attribute 'Rows'
+      # AttributeError: The dataset has no 'Pixel Data', 'Float Pixel Data' or 'Double Float Pixel Data' element, no pixel data to decode
+      # pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Information header or the 'DICM' prefix is missing from the header.
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 }
