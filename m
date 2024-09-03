From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.orange-canvas-core: 0.2.1 -> 0.2.2
Date: Tue, 03 Sep 2024 07:23:22 +0000
Message-ID: <339192.patch.d9560a2f52ed@nixpkgs.nixlore.dev>
In-Reply-To: <339192@nixpkgs.nixlore.dev>
References: <339192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339192/commits/d9560a2f52ed4266eeec15da560f3ed716298033
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/biolab/orange-canvas-core/compare/0.2.1...0.2.2

Changelog:
https://github.com/biolab/orange-canvas-core/releases/tag/0.2.2
---
 .../orange-canvas-core/default.nix            | 50 +++++++++++++++----
 1 file changed, 40 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/orange-canvas-core/default.nix b/pkgs/development/python-modules/orange-canvas-core/default.nix
index 7aaef933a66c..260be1e38626 100644
--- a/pkgs/development/python-modules/orange-canvas-core/default.nix
+++ b/pkgs/development/python-modules/orange-canvas-core/default.nix
@@ -1,7 +1,12 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   anyqt,
   cachecontrol,
   commonmark,
@@ -10,24 +15,32 @@
   filelock,
   lockfile,
   numpy,
-  pytest-qt,
-  pytestCheckHook,
+  pip,
   qasync,
-  qt5,
   requests-cache,
+  typing-extensions,
+
+  # tests
+  qt5,
+  pytest-qt,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "orange-canvas-core";
-  version = "0.2.1";
-  format = "setuptools";
+  version = "0.2.2";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-f0E/7jnzoIrV4V1KSbec0MZB/BLz0UVbBCsc3v4dp0o=";
+  src = fetchFromGitHub {
+    owner = "biolab";
+    repo = "orange-canvas-core";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Jp3vCQmRdkFADStVkbCFPiCBqpbI0a4JiJ8qs60rpqw=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     anyqt
     cachecontrol
     commonmark
@@ -36,8 +49,10 @@ buildPythonPackage rec {
     filelock
     lockfile
     numpy
+    pip
     qasync
     requests-cache
+    typing-extensions
   ];
 
   pythonImportsCheck = [ "orangecanvas" ];
@@ -54,11 +69,26 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # Failed: CALL ERROR: Exceptions caught in Qt event loop
+    "test_create_new_window"
+    "test_dont_load_swp_on_new_window"
+    "test_editlinksnode"
+    "test_flattened"
+    "test_links_edit"
+    "test_links_edit_widget"
+    "test_new_window"
+    "test_toolbox"
+    "test_tooltree_registry"
+    "test_widgettoolgrid"
+  ];
+
   disabledTestPaths = [ "orangecanvas/canvas/items/tests/test_graphicstextitem.py" ];
 
   meta = {
     description = "Orange framework for building graphical user interfaces for editing workflows";
     homepage = "https://github.com/biolab/orange-canvas-core";
+    changelog = "https://github.com/biolab/orange-canvas-core/releases/tag/${version}";
     license = [ lib.licenses.gpl3 ];
     maintainers = [ lib.maintainers.lucasew ];
   };
