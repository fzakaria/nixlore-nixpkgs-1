From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtdeclarative: reformat with nixfmt-rfc-style
Date: Sun, 08 Dec 2024 23:33:44 +0000
Message-ID: <363404.patch.d5d3e6e9ec35@nixpkgs.nixlore.dev>
In-Reply-To: <363404@nixpkgs.nixlore.dev>
References: <363404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363404/commits/d5d3e6e9ec357b990460af4bf57963ee1f77b7ef
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qt-6/modules/qtdeclarative/default.nix    | 43 +++++++++++--------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index 196f3d782fcd..66bda00fe566 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -1,17 +1,23 @@
-{ qtModule
-, qtbase
-, qtlanguageserver
-, qtshadertools
-, openssl
-, stdenv
-, lib
-, pkgsBuildBuild
+{
+  qtModule,
+  qtbase,
+  qtlanguageserver,
+  qtshadertools,
+  openssl,
+  stdenv,
+  lib,
+  pkgsBuildBuild,
 }:
 
 qtModule {
   pname = "qtdeclarative";
 
-  propagatedBuildInputs = [ qtbase qtlanguageserver qtshadertools openssl ];
+  propagatedBuildInputs = [
+    qtbase
+    qtlanguageserver
+    qtshadertools
+    openssl
+  ];
   strictDeps = true;
 
   patches = [
@@ -21,13 +27,14 @@ qtModule {
     ./use-versioned-import-path.patch
   ];
 
-  cmakeFlags = [
-    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
-    # for some reason doesn't get found automatically on Darwin
-    "-DPython_EXECUTABLE=${lib.getExe pkgsBuildBuild.python3}"
-  ]
-  # Conditional is required to prevent infinite recursion during a cross build
-  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
-  ];
+  cmakeFlags =
+    [
+      "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
+      # for some reason doesn't get found automatically on Darwin
+      "-DPython_EXECUTABLE=${lib.getExe pkgsBuildBuild.python3}"
+    ]
+    # Conditional is required to prevent infinite recursion during a cross build
+    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
+    ];
 }
