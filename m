From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] pyqt6: separate buildInputs from nativeBuildInputs
Date: Sat, 04 Nov 2023 21:36:08 +0000
Message-ID: <265528.patch.d75aec055928@nixpkgs.nixlore.dev>
In-Reply-To: <265528@nixpkgs.nixlore.dev>
References: <265528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265528/commits/d75aec055928296c6a7f3b61e7a6aa771eda84e6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/6.x.nix | 25 ++++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index 51f0341703e1..2632808aab94 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -19,6 +19,9 @@
 #, withConnectivity ? true
 , withPrintSupport ? true
 , cups
+, buildPackages
+, pkgsBuildTarget
+, pkgsHostTarget
 }:
 
 buildPythonPackage rec {
@@ -65,34 +68,30 @@ buildPythonPackage rec {
 
   dontWrapQtApps = true;
 
-  nativeBuildInputs = with qt6Packages; [
+  nativeBuildInputs = [
     pkg-config
     lndir
     sip
-    qtbase
-    qtsvg
-    qtdeclarative
-    qtwebchannel
+    buildPackages.stdenv.cc.cc
+  ] ++ (with pkgsBuildTarget.targetPackages.qt6Packages; [
     qmake
-    qtquick3d
-    qtquicktimeline
-  ]
-  # ++ lib.optional withConnectivity qtconnectivity
-  ++ lib.optional withMultimedia qtmultimedia
-  ++ lib.optional withWebSockets qtwebsockets
-  ++ lib.optional withLocation qtlocation
-  ;
+    qtbase
+  ]);
 
   buildInputs = with qt6Packages; [
     dbus
     qtbase
+    qtbase.dev
     qtsvg
     qtdeclarative
     pyqt-builder
     qtquick3d
     qtquicktimeline
+    qtwebchannel
+    qtquicktimeline
   ]
   # ++ lib.optional withConnectivity qtconnectivity
+  ++ lib.optional withMultimedia qtmultimedia
   ++ lib.optional withWebSockets qtwebsockets
   ++ lib.optional withLocation qtlocation
   ;
