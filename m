From: "eryngion" <eryngion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/26] qt5.qtwayland: fix cross compilation and dependencies
Date: Mon, 13 Nov 2023 22:01:26 +0000
Message-ID: <267311.patch.3c7ac682cb68@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311/commits/3c7ac682cb68b8645c37f4858117e523fdb61a88
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs only qtdeclarative to build, not qtquickcontrols.
---
 .../libraries/qt-5/modules/qtwayland.nix      | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwayland.nix b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
index 674ab85bea61..f6d0cb8e3910 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
@@ -1,24 +1,32 @@
 {
   qtModule,
   qtbase,
-  qtquickcontrols,
+  qtdeclarative,
+  qtwayland,
   wayland,
   wayland-scanner,
   pkg-config,
+  buildPackages,
+  stdenv,
   lib,
 }:
 
+let
+  isCrossBuild = !(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform);
+in
+
 qtModule {
   pname = "qtwayland";
-  propagatedBuildInputs = [
-    qtbase
-    qtquickcontrols
+  propagatedBuildInputs = [ qtbase ];
+  buildInputs = [
+    wayland
+    qtdeclarative
   ];
-  buildInputs = [ wayland ];
   nativeBuildInputs = [
     pkg-config
     wayland-scanner
-  ];
+  ]
+  ++ lib.optional isCrossBuild qtwayland.bin;
   outputs = [
     "out"
     "dev"
@@ -30,5 +38,6 @@ qtModule {
     # context).
     ./qtwayland-app_id.patch
   ];
+  disallowedReferences = lib.optional isCrossBuild buildPackages.qt5.qtwayland.bin;
   meta.badPlatforms = lib.platforms.darwin;
 }
