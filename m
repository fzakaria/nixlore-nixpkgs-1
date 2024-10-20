From: "Laurent Meunier" <laurent@deltalima.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] opentrack: add wine output support
Date: Sun, 20 Oct 2024 08:32:18 +0000
Message-ID: <349971.patch.77009d21ede7@nixpkgs.nixlore.dev>
In-Reply-To: <349971@nixpkgs.nixlore.dev>
References: <349971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349971/commits/77009d21ede7fc52deff7231488f4dd71f312773
X-GitHub-Login: lmeunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/opentrack/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/opentrack/default.nix b/pkgs/applications/misc/opentrack/default.nix
index 43c24902fbdf..13466240ffe0 100644
--- a/pkgs/applications/misc/opentrack/default.nix
+++ b/pkgs/applications/misc/opentrack/default.nix
@@ -1,4 +1,5 @@
 {
+  pkgs,
   mkDerivation,
   lib,
   callPackage,
@@ -18,6 +19,7 @@
   makeDesktopItem,
   fetchurl,
   fetchpatch,
+  wineWowPackages,
 }: let
   version = "2023.3.0";
 
@@ -49,15 +51,18 @@ in
     ];
 
     nativeBuildInputs = [cmake pkg-config ninja copyDesktopItems];
-    buildInputs = [qtbase qttools opencv4 procps eigen libXdmcp libevdev aruco];
+    buildInputs = [qtbase qttools opencv4 procps eigen libXdmcp libevdev aruco]
+      ++ lib.optionals pkgs.stdenv.targetPlatform.isx86_64 [ wineWowPackages.stable ];
 
     env.NIX_CFLAGS_COMPILE = "-Wall -Wextra -Wpedantic -ffast-math -O3";
     dontWrapQtApps = true;
 
     cmakeFlags = [
+      "-GNinja"
+      "-DCMAKE_BUILD_TYPE=Release"
       "-DSDK_ARUCO_LIBPATH=${aruco}/lib/libaruco.a"
       "-DSDK_XPLANE=${xplaneSdk}"
-    ];
+    ] ++ lib.optionals pkgs.stdenv.targetPlatform.isx86_64 [ "-DSDK_WINE=ON" ];
 
     postInstall = ''
       wrapQtApp $out/bin/opentrack
