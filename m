From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] pyqt6.qtwebengine: fix cross
Date: Sat, 04 Nov 2023 21:36:22 +0000
Message-ID: <265528.patch.8421982121f3@nixpkgs.nixlore.dev>
In-Reply-To: <265528@nixpkgs.nixlore.dev>
References: <265528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265528/commits/8421982121f3739a8c1136171bf463369a653bac
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyqt6-webengine.nix        | 27 +++++++++++++++----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt6-webengine.nix b/pkgs/development/python-modules/pyqt6-webengine.nix
index 9ee08a7d5787..fe12b9d79085 100644
--- a/pkgs/development/python-modules/pyqt6-webengine.nix
+++ b/pkgs/development/python-modules/pyqt6-webengine.nix
@@ -8,7 +8,12 @@
 , qt6Packages
 , pythonOlder
 , pyqt6
+, pyqt6-sip
+, setuptools
 , python
+, pkgsHostTarget
+, pkgsBuildTarget
+, buildPackages
 }:
 
 buildPythonPackage rec {
@@ -41,26 +46,38 @@ buildPythonPackage rec {
   # does not use the enableParallelBuilding flag
   postUnpack = ''
     export MAKEFLAGS+=" -j$NIX_BUILD_CORES"
+    export QT_ADDITIONAL_PACKAGES_PREFIX_PATH+="${qt6Packages.qtwebengine.dev}:${qt6Packages.qtwebengine}"
+    export QMAKEPATH+="${qt6Packages.qtwebengine.dev}:${qt6Packages.qtwebengine}"
   '';
 
   outputs = [ "out" "dev" ];
 
   dontWrapQtApps = true;
 
-  nativeBuildInputs = with qt6Packages; [
+  nativeBuildInputs = [
     pkg-config
     lndir
-    sip
-    qmake
-    pyqt-builder
+    buildPackages.python3Packages.sip
+    pkgsHostTarget.qt6Packages.qtbase
+    pkgsHostTarget.qt6Packages.qmake
+    qt6Packages.qtbase
+    qt6Packages.qmake
   ];
 
   buildInputs = with qt6Packages; [
+    qtbase
+    qmake
+    qtdeclarative
     qtwebengine
+    qtwebengine.dev
+    pyqt6
+    pyqt6-sip
+    pyqt-builder
   ];
 
   propagatedBuildInputs = [
-    pyqt6
+    qt6Packages.qtbase
+    setuptools
   ];
 
   passthru = {
