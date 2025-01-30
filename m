From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ahk_x11: 1.0.4 -> 1.0.4-unstable-2025-01-30; use Crystal 1.11
Date: Thu, 30 Jan 2025 20:40:33 +0000
Message-ID: <378118.patch.04c6ab4cf444@nixpkgs.nixlore.dev>
In-Reply-To: <378118@nixpkgs.nixlore.dev>
References: <378118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378118/commits/04c6ab4cf444ceeb7abbde6da33dfd9ebf27d6c6
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ah/ahk_x11/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ah/ahk_x11/package.nix b/pkgs/by-name/ah/ahk_x11/package.nix
index 327d801653c6..8b539be7f6c2 100644
--- a/pkgs/by-name/ah/ahk_x11/package.nix
+++ b/pkgs/by-name/ah/ahk_x11/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  crystal,
+  crystal_1_11,
   copyDesktopItems,
   linkFarm,
   fetchgit,
@@ -22,7 +22,7 @@
 # NOTICE: AHK_X11 from this package does not support compiling scripts into portable executables.
 let
   pname = "ahk_x11";
-  version = "1.0.4";
+  version = "1.0.4-unstable-2025-01-30"; # 1.0.4 cannot build on Crystal 1.12 or below.
 
   inherit (xorg)
     libXinerama
@@ -31,6 +31,9 @@ let
     libXi
     ;
 
+  # See upstream README. Crystal 1.11 or below is needed to work around phil294/AHK_X11#89.
+  crystal = crystal_1_11;
+
 in
 crystal.buildCrystalPackage {
   inherit pname version;
@@ -38,8 +41,8 @@ crystal.buildCrystalPackage {
   src = fetchFromGitHub {
     owner = "phil294";
     repo = "AHK_X11";
-    rev = version;
-    hash = "sha256-Kxe0tLbER1XFnnfUUIiy9CgCgz2qK21AIk4DfHymKlI=";
+    rev = "66eb5208d95f4239822053c7d35f32bc62d57573"; # tag = version;
+    hash = "sha256-KzD5ExYPRYgsYO+/hlnoQpBJwokjaK5lYL2kobI2XQ0=";
     fetchSubmodules = true;
   };
 
