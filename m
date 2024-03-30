From: "Adam Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] xivlauncher-rb: init at 1.0.8.2
Date: Sat, 30 Mar 2024 20:05:03 +0000
Message-ID: <300317.patch.0cd7c7e6c58d@nixpkgs.nixlore.dev>
In-Reply-To: <300317@nixpkgs.nixlore.dev>
References: <300317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300317/commits/0cd7c7e6c58dc95f4364df67742dd16dea308700
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xivlauncher/package.nix | 35 ++++++++++++++++++-------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/xi/xivlauncher/package.nix b/pkgs/by-name/xi/xivlauncher/package.nix
index cea9a6e32ecc..70ff9120cf2c 100644
--- a/pkgs/by-name/xi/xivlauncher/package.nix
+++ b/pkgs/by-name/xi/xivlauncher/package.nix
@@ -1,19 +1,34 @@
 { lib, buildDotnetModule, fetchFromGitHub, dotnetCorePackages, SDL2, libsecret, glib, gnutls, aria2, steam, gst_all_1
 , copyDesktopItems, makeDesktopItem, makeWrapper
-, useSteamRun ? true }:
+, useSteamRun ? true
+, useRbPatchedLauncher ? false }:
 
 let
-  rev = "1.0.8";
+  goatcorp = {
+    version = "1.0.8";
+    owner = "goatcorp";
+    rev = goatcorp.version;
+    hash = "sha256-x4W5L4k+u0MYKDWJu82QcXARW0zjmqqwGiueR1IevMk=";
+  };
+
+  rankynbass = {
+    version = "1.0.8.2";
+    owner = "rankynbass";
+    rev = "rb-v${rankynbass.version}";
+    hash = "sha256-YU+oCBl+VnHZ5VanRECLTaCmj+0QaVF0lbzST9HikEs=";
+  };
+
+  source = if useRbPatchedLauncher then rankynbass else goatcorp;
 in
   buildDotnetModule rec {
-    pname = "XIVLauncher";
-    version = rev;
+    pname = "XIVLauncher${lib.optionalString useRbPatchedLauncher "-RB"}";
+    version = source.version;
 
     src = fetchFromGitHub {
-      owner = "goatcorp";
+      owner = source.owner;
       repo = "XIVLauncher.Core";
-      inherit rev;
-      hash = "sha256-x4W5L4k+u0MYKDWJu82QcXARW0zjmqqwGiueR1IevMk=";
+      rev = source.rev;
+      hash = source.hash;
       fetchSubmodules = true;
     };
 
@@ -25,7 +40,7 @@ in
     nugetDeps = ./deps.nix; # File generated with `nix-build -A xivlauncher.passthru.fetch-deps`
 
     dotnetFlags = [
-      "-p:BuildHash=${rev}"
+      "-p:BuildHash=${source.rev}"
       "-p:PublishSingleFile=false"
     ];
 
@@ -65,7 +80,7 @@ in
         name = "xivlauncher";
         exec = "XIVLauncher.Core";
         icon = "xivlauncher";
-        desktopName = "XIVLauncher";
+        desktopName = "XIVLauncher${lib.optionalString useRbPatchedLauncher "-RB"}";
         comment = meta.description;
         categories = [ "Game" ];
         startupWMClass = "XIVLauncher.Core";
@@ -74,7 +89,7 @@ in
 
     meta = with lib; {
       description = "Custom launcher for FFXIV";
-      homepage = "https://github.com/goatcorp/XIVLauncher.Core";
+      homepage = "https://github.com/${source.owner}/XIVLauncher.Core";
       license = licenses.gpl3;
       maintainers = with maintainers; [ sersorrel witchof0x20 ];
       platforms = [ "x86_64-linux" ];
