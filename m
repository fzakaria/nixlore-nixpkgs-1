From: "eryngion" <eryngion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/26] python3Packages.pyqt5: update cross
Date: Mon, 13 Nov 2023 22:01:32 +0000
Message-ID: <267311.patch.b4abf627d9e8@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311/commits/b4abf627d9e884431156fca01a284ef9aaf84d66
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/5.x.nix | 34 ++++----------------
 1 file changed, 6 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
index 66138c7cb5a1..cfd31b9d3fbf 100644
--- a/pkgs/development/python-modules/pyqt/5.x.nix
+++ b/pkgs/development/python-modules/pyqt/5.x.nix
@@ -7,7 +7,6 @@
   fetchPypi,
   pkg-config,
   dbus,
-  lndir,
   dbus-python,
   sip,
   pyqt5-sip,
@@ -22,7 +21,6 @@
   withLocation ? false,
   withSerialPort ? false,
   withTools ? false,
-  pkgsBuildTarget,
   dbusSupport ? !stdenv.hostPlatform.isDarwin,
 }:
 
@@ -120,42 +118,22 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     pkg-config
-  ]
-  ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ libsForQt5.qmake ]
-  ++ [
+    libsForQt5.qmake
     setuptools
-    lndir
     sip
-  ]
-  ++ (
-    with pkgsBuildTarget.targetPackages.libsForQt5;
-    [ ]
-    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ qmake ]
-    ++ [
-      qtbase
-      qtsvg
-      qtdeclarative
-      qtwebchannel
-    ]
-    ++ lib.optional withConnectivity qtconnectivity
-    ++ lib.optional withMultimedia qtmultimedia
-    ++ lib.optional withWebKit qtwebkit
-    ++ lib.optional withWebSockets qtwebsockets
-    ++ lib.optional withLocation qtlocation
-    ++ lib.optional withSerialPort qtserialport
-    ++ lib.optional withTools qttools
-  );
+  ];
 
   buildInputs =
     with libsForQt5;
-    [ dbus ]
-    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ qtbase ]
-    ++ [
+    [
+      dbus
+      qtbase
       qtsvg
       qtdeclarative
       pyqt-builder
     ]
     ++ lib.optional withConnectivity qtconnectivity
+    ++ lib.optional withMultimedia qtmultimedia
     ++ lib.optional withWebKit qtwebkit
     ++ lib.optional withWebSockets qtwebsockets
     ++ lib.optional withLocation qtlocation
