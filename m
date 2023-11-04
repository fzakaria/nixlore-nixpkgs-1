From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] pyqt6: fix cross
Date: Sat, 04 Nov 2023 21:36:23 +0000
Message-ID: <265528.patch.cebff93eb7de@nixpkgs.nixlore.dev>
In-Reply-To: <265528@nixpkgs.nixlore.dev>
References: <265528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265528/commits/cebff93eb7de2c2124aaf6f7eb7a5c7f9b293980
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/6.x.nix  | 28 +++++++++++++++----
 .../python-modules/pyqt/pyproject-cross.patch | 19 +++++++++++++
 2 files changed, 42 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyqt/pyproject-cross.patch

diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index 2632808aab94..f81dba1d0f52 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -22,8 +22,11 @@
 , buildPackages
 , pkgsBuildTarget
 , pkgsHostTarget
+, pkgs
 }:
 
+assert withWebSockets;
+
 buildPythonPackage rec {
   pname = "PyQt6";
   version = "6.5.2";
@@ -43,6 +46,9 @@ buildPythonPackage rec {
     # ./pyqt5-fix-dbus-mainloop-support.patch
     # confirm license when installing via pyqt6_sip
     ./pyqt5-confirm-license.patch
+  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    # Adapted from Void Linux
+    ./pyproject-cross.patch
   ];
 
   # be more verbose
@@ -76,25 +82,28 @@ buildPythonPackage rec {
   ] ++ (with pkgsBuildTarget.targetPackages.qt6Packages; [
     qmake
     qtbase
+    qtdeclarative
+    qtwebchannel
   ]);
 
-  buildInputs = with qt6Packages; [
+  buildInputs = lib.optionals dbusSupport [
     dbus
+  ] ++ (with qt6Packages; [
     qtbase
     qtbase.dev
     qtsvg
     qtdeclarative
     pyqt-builder
     qtquick3d
-    qtquicktimeline
     qtwebchannel
+    qtwebchannel.dev
     qtquicktimeline
   ]
   # ++ lib.optional withConnectivity qtconnectivity
   ++ lib.optional withMultimedia qtmultimedia
   ++ lib.optional withWebSockets qtwebsockets
   ++ lib.optional withLocation qtlocation
-  ;
+  );
 
   propagatedBuildInputs = [
     dbus-python
@@ -124,6 +133,7 @@ buildPythonPackage rec {
     "PyQt6.QtWidgets"
     "PyQt6.QtGui"
     "PyQt6.QtQuick"
+    "PyQt6.QtWebChannel"
   ]
   ++ lib.optional withWebSockets "PyQt6.QtWebSockets"
   ++ lib.optional withMultimedia "PyQt6.QtMultimedia"
@@ -131,8 +141,16 @@ buildPythonPackage rec {
   ++ lib.optional withLocation "PyQt6.QtPositioning"
   ;
 
-  # fix build with qt 6.6
-  env.NIX_CFLAGS_COMPILE = "-fpermissive";
+  env = {
+    NIX_CFLAGS_COMPILE = lib.concatStringsSep " " ([
+      # fix build with qt 6.6
+      "-fpermissive"
+    ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+      "-Wno-cast-function-type"
+    ]);
+  } // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
+    EMULATOR = stdenv.hostPlatform.emulator buildPackages;
+  };
 
   meta = with lib; {
     description = "Python bindings for Qt6";
diff --git a/pkgs/development/python-modules/pyqt/pyproject-cross.patch b/pkgs/development/python-modules/pyqt/pyproject-cross.patch
new file mode 100644
index 000000000000..75bd4300a3ed
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt/pyproject-cross.patch
@@ -0,0 +1,19 @@
+Index: PyQt6-6.1.0/project.py
+===================================================================
+--- PyQt6-6.1.0.orig/project.py
++++ PyQt6-6.1.0/project.py
+@@ -49,6 +49,14 @@ class PyQt(PyQtProject):
+         #   QtNfc, QtPositioning, QtLocation, QtRemoteObjects, QtSensors,
+         #   QtSerialPort, QtTextToSpeech, QtWebChannel, QtWebSockets
+ 
++    def run_command(self, args, *, fatal=True):
++        """ Run a command and display the output if requested. """
++        emulator = os.environ.get("EMULATOR")
++        builddir = os.environ.get("NIX_BUILD_TOP")
++        if emulator and args[0].startswith(builddir):
++            args.insert(0, emulator)
++        super().run_command(args, fatal=fatal)
++
+     def apply_user_defaults(self, tool):
+         """ Set default values where needed. """
+ 
