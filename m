From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qt6.qtwayland: fix cross compilation
Date: Sat, 03 May 2025 07:07:22 +0000
Message-ID: <403830.patch.3db367e4342d@nixpkgs.nixlore.dev>
In-Reply-To: <403830@nixpkgs.nixlore.dev>
References: <403830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403830/commits/3db367e4342dd234d67a977d5bfeeda1fba15335
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtwayland.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index 791612abe8ab..ad5fdd6dfea9 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -1,4 +1,6 @@
 {
+  pkgsBuildBuild,
+  stdenv,
   lib,
   qtModule,
   qtbase,
@@ -38,6 +40,10 @@ qtModule {
   buildInputs = [ libdrm ];
   nativeBuildInputs = [ pkg-config ];
 
+  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6WaylandScannerTools_DIR=${pkgsBuildBuild.qt6.qtwayland}/lib/cmake/Qt6WaylandScannerTools"
+  ];
+
   meta = {
     platforms = lib.platforms.unix;
     badPlatforms = lib.platforms.darwin;
