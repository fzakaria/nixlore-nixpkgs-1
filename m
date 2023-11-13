From: "eryngion" <eryngion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] python3Packages.pyqtwebengine: update cross compilation support
Date: Mon, 13 Nov 2023 22:01:33 +0000
Message-ID: <267311.patch.1641abb975dc@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311/commits/1641abb975dc45b3b8fdd62dee31ae9b82f01838
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect here that qtwebengine will propagate qtwebchannel and qtdeclarative and that
qtdeclarative will propagate itself as a nativeBuildInput. But maybe we
shouldn't rely on those propagations?
---
 .../python-modules/pyqtwebengine/default.nix  | 21 ++-----------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
index 295f8d3ad991..1b224de77b84 100644
--- a/pkgs/development/python-modules/pyqtwebengine/default.nix
+++ b/pkgs/development/python-modules/pyqtwebengine/default.nix
@@ -46,19 +46,13 @@ buildPythonPackage (
       pkg-config
       libsForQt5.qmake
       libsForQt5.wrapQtAppsHook
+      pyqt-builder
+      setuptools
     ]
     ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ sip ]
     ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
       python.pythonOnBuildForHost.pkgs.sip
     ]
-    ++ [
-      libsForQt5.qtbase
-      libsForQt5.qtsvg
-      libsForQt5.qtwebengine
-      pyqt-builder
-      setuptools
-    ]
-    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ libsForQt5.qtdeclarative ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
       autoSignDarwinBinariesHook
     ];
@@ -68,10 +62,6 @@ buildPythonPackage (
       libsForQt5.qtbase
       libsForQt5.qtsvg
       libsForQt5.qtwebengine
-    ]
-    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-      libsForQt5.qtwebchannel
-      libsForQt5.qtdeclarative
     ];
 
     propagatedBuildInputs = [ pyqt5 ];
@@ -102,11 +92,4 @@ buildPythonPackage (
       hydraPlatforms = lib.lists.intersectLists libsForQt5.qtwebengine.meta.platforms mesa.meta.platforms;
     };
   }
-  // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
-    # TODO: figure out why the env hooks aren't adding these inclusions automatically
-    env.NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
-      "-I${lib.getDev libsForQt5.qtbase}/include/QtPrintSupport/"
-      "-I${lib.getDev libsForQt5.qtwebchannel}/include/QtWebChannel/"
-    ];
-  }
 )
