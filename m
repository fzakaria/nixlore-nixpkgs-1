From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt6.qttools: fix cross compilation
Date: Sat, 03 May 2025 07:07:21 +0000
Message-ID: <403830.patch.33039560627e@nixpkgs.nixlore.dev>
In-Reply-To: <403830@nixpkgs.nixlore.dev>
References: <403830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403830/commits/33039560627e274aadffa0b85b81a6ff9651ad47
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qttools/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qttools/default.nix b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
index da5c50482588..a2b9a36da4ee 100644
--- a/pkgs/development/libraries/qt-6/modules/qttools/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
@@ -1,4 +1,5 @@
 {
+  pkgsBuildBuild,
   qtModule,
   stdenv,
   lib,
@@ -20,6 +21,10 @@ qtModule {
     qtbase
     qtdeclarative
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ cups ];
+  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6LinguistTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6LinguistTools"
+    "-DQt6ToolsTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6ToolsTools"
+  ];
   patches = [
     ./paths.patch
   ];
