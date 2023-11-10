From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] treewide: replace ghostscript in pythonmodules with headless
Date: Fri, 10 Nov 2023 16:21:22 +0000
Message-ID: <266696.patch.3615754b6e17@nixpkgs.nixlore.dev>
In-Reply-To: <266696@nixpkgs.nixlore.dev>
References: <266696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266696/commits/3615754b6e17c8411da3fa5412b61153c8aa63ac
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/img2pdf/default.nix    | 4 ++--
 pkgs/development/python-modules/ocrmypdf/default.nix   | 4 ++--
 pkgs/development/python-modules/pydyf/default.nix      | 4 ++--
 pkgs/development/python-modules/pygmt/default.nix      | 4 ++--
 pkgs/development/python-modules/weasyprint/default.nix | 4 ++--
 5 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/img2pdf/default.nix b/pkgs/development/python-modules/img2pdf/default.nix
index a94681ada0f1..375d672bafff 100644
--- a/pkgs/development/python-modules/img2pdf/default.nix
+++ b/pkgs/development/python-modules/img2pdf/default.nix
@@ -10,7 +10,7 @@
 , pillow
 , stdenv
 , exiftool
-, ghostscript
+, ghostscript_headless
 , imagemagick
 , mupdf
 , netpbm
@@ -68,7 +68,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     exiftool
-    ghostscript
+    ghostscript_headless
     imagemagick
     mupdf
     netpbm
diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
index 05b71d2b4520..c66d611b49fe 100644
--- a/pkgs/development/python-modules/ocrmypdf/default.nix
+++ b/pkgs/development/python-modules/ocrmypdf/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , deprecation
 , fetchFromGitHub
-, ghostscript
+, ghostscript_headless
 , hypothesis
 , img2pdf
 , importlib-resources
@@ -55,7 +55,7 @@ buildPythonPackage rec {
   patches = [
     (substituteAll {
       src = ./paths.patch;
-      gs = lib.getExe ghostscript;
+      gs = lib.getExe ghostscript_headless;
       jbig2 = lib.getExe jbig2enc;
       pngquant = lib.getExe pngquant;
       tesseract = lib.getExe tesseract;
diff --git a/pkgs/development/python-modules/pydyf/default.nix b/pkgs/development/python-modules/pydyf/default.nix
index 0cf3c5677cdc..dbdc01a70f83 100644
--- a/pkgs/development/python-modules/pydyf/default.nix
+++ b/pkgs/development/python-modules/pydyf/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , flit-core
-, ghostscript
+, ghostscript_headless
 , pillow
 , pytestCheckHook
 , pythonOlder
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    ghostscript
+    ghostscript_headless
     pillow
     pytestCheckHook
   ];
diff --git a/pkgs/development/python-modules/pygmt/default.nix b/pkgs/development/python-modules/pygmt/default.nix
index 31b9fdd7c3a1..bf311550ce4e 100644
--- a/pkgs/development/python-modules/pygmt/default.nix
+++ b/pkgs/development/python-modules/pygmt/default.nix
@@ -12,7 +12,7 @@
 , xarray
 , pytest-mpl
 , ipython
-, ghostscript
+, ghostscript_headless
 , pytestCheckHook
 }:
 
@@ -50,7 +50,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-mpl
-    ghostscript
+    ghostscript_headless
     ipython
   ];
 
diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
index d5fc26be9c68..4978d2e6b3b3 100644
--- a/pkgs/development/python-modules/weasyprint/default.nix
+++ b/pkgs/development/python-modules/weasyprint/default.nix
@@ -8,7 +8,7 @@
 , flit-core
 , fontconfig
 , fonttools
-, ghostscript
+, ghostscript_headless
 , glib
 , harfbuzz
 , html5lib
@@ -64,7 +64,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    ghostscript
+    ghostscript_headless
   ];
 
   disabledTests = [
