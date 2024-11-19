From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nzportable: add desktop item and icons
Date: Tue, 19 Nov 2024 08:50:03 +0000
Message-ID: <357199.patch.26287133a74d@nixpkgs.nixlore.dev>
In-Reply-To: <357199@nixpkgs.nixlore.dev>
References: <357199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357199/commits/26287133a74dd3bc0544e1612bb3a998189feec7
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nz/nzportable/package.nix | 27 ++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/by-name/nz/nzportable/package.nix b/pkgs/by-name/nz/nzportable/package.nix
index 7d38d9837893..cd705820c8ba 100644
--- a/pkgs/by-name/nz/nzportable/package.nix
+++ b/pkgs/by-name/nz/nzportable/package.nix
@@ -11,6 +11,9 @@
   zip,
   gettext,
   writableDirWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  imagemagick,
 
   libpng,
   zlib,
@@ -85,6 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
     zip
     gettext
     writableDirWrapper
+    copyDesktopItems
+    imagemagick
   ];
 
   buildInputs =
@@ -128,9 +133,31 @@ stdenv.mkDerivation (finalAttrs: {
       "FTE_TOOL_MASTER"
     ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "nzportable";
+      desktopName = "Nazi Zombies: Portable";
+      comment = description;
+      icon = "nzportable";
+      exec = "nzportable";
+      categories = [
+        "Game"
+        "ActionGame"
+        "Shooter"
+      ];
+      keywords = [
+        "Zombies"
+        "CoD"
+      ];
+      prefersNonDefaultGPU = true;
+    })
+  ];
+
   postInstall = ''
     # Remove original FTEQW desktop file
     rm $out/share/applications/fteqw.desktop
+    mkdir -p $out/share/icons/hicolor/256x256/apps
+    magick ${nzportable-assets}/gfx/menu/nzp_logo.tga $out/share/icons/hicolor/256x256/apps/nzportable.png
   '';
 
   postFixup =
