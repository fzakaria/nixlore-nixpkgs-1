From: "Sam Willcocks" <sam@wlcx.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyqt6: remove unused feature flags
Date: Tue, 08 Apr 2025 14:26:40 +0000
Message-ID: <397111.patch.50e6bf72844a@nixpkgs.nixlore.dev>
In-Reply-To: <397111@nixpkgs.nixlore.dev>
References: <397111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397111/commits/50e6bf72844a21d9353533f6270eaadd3a0c0723
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/6.x.nix | 94 ++++++++------------
 1 file changed, 39 insertions(+), 55 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index 925f1eb2bc18..d39c942c1963 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -13,12 +13,6 @@
   qt6Packages,
   pythonOlder,
   mesa,
-  withMultimedia ? true,
-  withWebSockets ? true,
-  withLocation ? true,
-  # Not currently part of PyQt6
-  #, withConnectivity ? true
-  withPrintSupport ? true,
   cups,
 }:
 
@@ -87,67 +81,57 @@ buildPythonPackage rec {
 
   dontWrapQtApps = true;
 
-  nativeBuildInputs =
-    with qt6Packages;
-    [
-      pkg-config
-      lndir
-      qtbase
-      qtsvg
-      qtdeclarative
-      qtwebchannel
-      qmake
-      qtquick3d
-      qtquicktimeline
-      qtwebengine
-    ]
-    # ++ lib.optional withConnectivity qtconnectivity
-    ++ lib.optional withMultimedia qtmultimedia
-    ++ lib.optional withWebSockets qtwebsockets
-    ++ lib.optional withLocation qtlocation;
-
-  buildInputs =
-    with qt6Packages;
-    [
-      dbus
-      qtbase
-      qtsvg
-      qtdeclarative
-      qtquick3d
-      qtquicktimeline
-    ]
-    # ++ lib.optional withConnectivity qtconnectivity
-    ++ lib.optional withWebSockets qtwebsockets
-    ++ lib.optional withLocation qtlocation;
+  nativeBuildInputs = with qt6Packages; [
+    pkg-config
+    lndir
+    qmake
+    qtbase
+    qtdeclarative
+    qtlocation
+    qtmultimedia
+    qtquick3d
+    qtquicktimeline
+    qtsvg
+    qtwebchannel
+    qtwebengine
+    qtwebsockets
+  ];
+
+  buildInputs = with qt6Packages; [
+    dbus
+    qtbase
+    qtsvg
+    qtdeclarative
+    qtquick3d
+    qtquicktimeline
+    qtwebsockets
+    qtlocation
+  ];
 
   propagatedBuildInputs =
     # ld: library not found for -lcups
-    lib.optionals (withPrintSupport && stdenv.hostPlatform.isDarwin) [ cups ];
+    lib.optionals stdenv.hostPlatform.isDarwin [ cups ];
 
   passthru = {
     inherit sip pyqt6-sip;
-    multimediaEnabled = withMultimedia;
-    WebSocketsEnabled = withWebSockets;
   };
 
   dontConfigure = true;
 
   # Checked using pythonImportsCheck, has no tests
 
-  pythonImportsCheck =
-    [
-      "PyQt6"
-      "PyQt6.QtCore"
-      "PyQt6.QtQml"
-      "PyQt6.QtWidgets"
-      "PyQt6.QtGui"
-      "PyQt6.QtQuick"
-      "PyQt6.QtPdf"
-    ]
-    ++ lib.optional withWebSockets "PyQt6.QtWebSockets"
-    ++ lib.optional withMultimedia "PyQt6.QtMultimedia"
-    # ++ lib.optional withConnectivity "PyQt6.QtConnectivity"
-    ++ lib.optional withLocation "PyQt6.QtPositioning";
+  pythonImportsCheck = [
+    "PyQt6"
+    "PyQt6.QtCore"
+    "PyQt6.QtQml"
+    "PyQt6.QtWidgets"
+    "PyQt6.QtGui"
+    "PyQt6.QtQuick"
+    "PyQt6.QtPdf"
+    "PyQt6.QtWebSockets"
+    "PyQt6.QtMultimedia"
+    "PyQt6.QtPositioning"
+  ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-address-of-temporary";
 
