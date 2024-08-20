From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] pixelflasher: fix desktopItems
Date: Tue, 20 Aug 2024 23:06:35 +0000
Message-ID: <336191.patch.86c8ddf925dc@nixpkgs.nixlore.dev>
In-Reply-To: <336191@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191/commits/86c8ddf925dce0eb4979dc6a473d168f571b5e1b
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelflasher/package.nix | 32 ++++++++++++++----------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
index 35d69688bb14..a077de0d353d 100644
--- a/pkgs/by-name/pi/pixelflasher/package.nix
+++ b/pkgs/by-name/pi/pixelflasher/package.nix
@@ -1,6 +1,7 @@
 {
   android-tools,
   cacert,
+  copyDesktopItems,
   fetchFromGitHub,
   lib,
   makeDesktopItem,
@@ -23,7 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   disabled = python3.pythonOlder "3.11";
 
-  nativeBuildInputs = [ wrapGAppsHook3 ];
+  nativeBuildInputs = [
+    copyDesktopItems
+    wrapGAppsHook3
+  ];
 
   buildInputs = with python3.pkgs; [
     android-tools
@@ -71,18 +75,20 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
-  desktopItem = makeDesktopItem {
-    desktopName = "PixelFlasher";
-    name = "pixelflasher";
-    exec = "pixelflasher";
-    icon = "pixelflasher";
-    categories = [ "Utility" ];
-    genericName = finalAttrs.meta.description;
-    noDisplay = false;
-    startupNotify = true;
-    terminal = false;
-    type = "Application";
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      desktopName = "PixelFlasher";
+      name = "pixelflasher";
+      exec = "pixelflasher";
+      icon = "pixelflasher";
+      categories = [ "Utility" ];
+      genericName = finalAttrs.meta.description;
+      noDisplay = false;
+      startupNotify = true;
+      terminal = false;
+      type = "Application";
+    })
+  ];
 
   passthru.updateScript = nix-update-script { };
 
