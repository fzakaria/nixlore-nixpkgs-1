From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.guidata: skip crashing tests on darwin
Date: Tue, 04 Mar 2025 17:26:29 +0000
Message-ID: <387050.patch.04e9a8e5ba8b@nixpkgs.nixlore.dev>
In-Reply-To: <387050@nixpkgs.nixlore.dev>
References: <387050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387050/commits/04e9a8e5ba8bd5edf8b0014ff3bf67682f0cdfcb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/guidata/default.nix        | 22 ++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/guidata/default.nix b/pkgs/development/python-modules/guidata/default.nix
index b5fbea838afa..2daa1f34b1a1 100644
--- a/pkgs/development/python-modules/guidata/default.nix
+++ b/pkgs/development/python-modules/guidata/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -7,9 +8,10 @@
   setuptools,
 
   # dependencies
+  distutils,
+  h5py,
   numpy,
   qtpy,
-  h5py,
   requests,
   tomli,
 
@@ -43,9 +45,10 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    distutils
+    h5py
     numpy
     qtpy
-    h5py
     requests
     tomli
   ];
@@ -62,6 +65,19 @@ buildPythonPackage rec {
     export QT_QPA_PLATFORM=offscreen
   '';
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Fatal Python error: Segmentation fault
+    # guidata/dataset/qtitemwidgets.py", line 633 in __init__
+    "test_all_items"
+    "test_loadsave_hdf5"
+    "test_loadsave_json"
+    # guidata/dataset/qtitemwidgets.py", line 581 in __init__
+    "test_editgroupbox"
+    "test_item_order"
+    # guidata/qthelpers.py", line 710 in exec_dialog
+    "test_arrayeditor"
+  ];
+
   pythonImportsCheck = [ "guidata" ];
 
   passthru = {
@@ -89,7 +105,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python library generating graphical user interfaces for easy dataset editing and display";
     homepage = "https://github.com/PlotPyStack/guidata";
-    changelog = "https://github.com/PlotPyStack/guidata/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/PlotPyStack/guidata/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ doronbehar ];
   };
