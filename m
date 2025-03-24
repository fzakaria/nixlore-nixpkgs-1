From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] looking-glass-client: B7-rc1 -> B7
Date: Mon, 24 Mar 2025 14:25:54 +0000
Message-ID: <392722.patch.f2986e68e375@nixpkgs.nixlore.dev>
In-Reply-To: <392722@nixpkgs.nixlore.dev>
References: <392722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392722/commits/f2986e68e375540d7025d9a3af7918c364c306f2
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9b8b1ba8c4083fb6cfe51d36e75e14a276a47b45)
---
 .../lo/looking-glass-client/package.nix       | 23 ++-----------------
 1 file changed, 2 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/lo/looking-glass-client/package.nix b/pkgs/by-name/lo/looking-glass-client/package.nix
index 973ca6ce4a0a..5e8ee0d2a684 100644
--- a/pkgs/by-name/lo/looking-glass-client/package.nix
+++ b/pkgs/by-name/lo/looking-glass-client/package.nix
@@ -1,9 +1,7 @@
 {
   stdenv,
   lib,
-  fetchpatch,
   fetchFromGitHub,
-  makeDesktopItem,
   pkg-config,
   cmake,
   freefont_ttf,
@@ -41,35 +39,19 @@
   pipewireSupport ? true,
   pulseSupport ? true,
 }:
-
-let
-  desktopItem = makeDesktopItem {
-    name = "looking-glass-client";
-    desktopName = "Looking Glass Client";
-    type = "Application";
-    exec = "looking-glass-client";
-    icon = "lg-logo";
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "looking-glass-client";
-  version = "B7-rc1";
+  version = "B7";
 
   src = fetchFromGitHub {
     owner = "gnif";
     repo = "LookingGlass";
     rev = finalAttrs.version;
-    hash = "sha256-ne1Q+67+P8RHcTsqdiSSwkFf0g3pSNT91WN/lsSzssU=";
+    hash = "sha256-I84oVLeS63mnR19vTalgvLvA5RzCPTXV+tSsw+ImDwQ=";
     fetchSubmodules = true;
   };
 
   patches = [
-    # Fix failing cmake assertion when disabling X11 whithout explicitly enabling Wayland.
-    (fetchpatch {
-      url = "https://github.com/gnif/LookingGlass/commit/20972cfd9b940fddf9e7f3d2887a271d16398979.patch";
-      hash = "sha256-CqB8AmOZ4YxnEsQkyu/ZEaun6ywpSh4B7PM+MFJF0qU=";
-      stripLen = 1;
-    })
     ./nanosvg-unvendor.diff
   ];
 
@@ -132,7 +114,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     mkdir -p $out/share/pixmaps
-    ln -s ${desktopItem}/share/applications $out/share/
     cp $src/resources/lg-logo.png $out/share/pixmaps
   '';
 
