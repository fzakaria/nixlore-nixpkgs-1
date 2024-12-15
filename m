From: "Dixon Sean Low Yan Feng" <dixonseanlow@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-cursors: 1.0.1 -> 1.0.2
Date: Sun, 15 Dec 2024 10:54:04 +0000
Message-ID: <365334.patch.7273024e2799@nixpkgs.nixlore.dev>
In-Reply-To: <365334@nixpkgs.nixlore.dev>
References: <365334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365334/commits/7273024e27996ad21b802d425a9f12d18257d0b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 82747d8fa78daad064914006a855cc1dc9a85ab8)
---
 pkgs/by-name/ca/catppuccin-cursors/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-cursors/package.nix b/pkgs/by-name/ca/catppuccin-cursors/package.nix
index bc85007b0c67..7a13f5402cfe 100644
--- a/pkgs/by-name/ca/catppuccin-cursors/package.nix
+++ b/pkgs/by-name/ca/catppuccin-cursors/package.nix
@@ -5,11 +5,10 @@
   inkscape,
   just,
   xcursorgen,
-  hyprcursor,
-  xcur2png,
   catppuccin-whiskers,
   python3,
   python3Packages,
+  zip,
 }:
 let
   dimensions = {
@@ -40,7 +39,7 @@ let
   };
   variantName = { palette, color }: palette + color;
   variants = lib.mapCartesianProduct variantName dimensions;
-  version = "1.0.1";
+  version = "1.0.2";
 in
 stdenvNoCC.mkDerivation {
   pname = "catppuccin-cursors";
@@ -50,18 +49,17 @@ stdenvNoCC.mkDerivation {
     owner = "catppuccin";
     repo = "cursors";
     rev = "v${version}";
-    hash = "sha256-l01L0UiE9bgUOMHhs74Bndarw2b6TaJGW/xU/8rfoAk=";
+    hash = "sha256-Mm0fRh/Shem65E/Cl0yyw+efEHOEt/OJ+MzL+3Mcbwc=";
   };
 
   nativeBuildInputs = [
     just
     inkscape
     xcursorgen
-    hyprcursor
-    xcur2png
     catppuccin-whiskers
     python3
     python3Packages.pyside6
+    zip
   ];
 
   outputs = variants ++ [ "out" ]; # dummy "out" output to prevent breakage
@@ -73,7 +71,7 @@ stdenvNoCC.mkDerivation {
 
     patchShebangs .
 
-    just all_with_hyprcursor
+    just all
 
     runHook postBuild
   '';
