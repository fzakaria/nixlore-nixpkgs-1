From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pablodraw: nixfmt
Date: Mon, 17 Mar 2025 19:14:26 +0000
Message-ID: <390735.patch.b97094460f65@nixpkgs.nixlore.dev>
In-Reply-To: <390735@nixpkgs.nixlore.dev>
References: <390735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390735/commits/b97094460f65fb84a1ebd9d1a6a900d8b00cf7cd
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pablodraw/package.nix | 36 +++++++++++++++++----------
 1 file changed, 23 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/pa/pablodraw/package.nix b/pkgs/by-name/pa/pablodraw/package.nix
index 7de1cf2e797f..17ae3c799b9e 100644
--- a/pkgs/by-name/pa/pablodraw/package.nix
+++ b/pkgs/by-name/pa/pablodraw/package.nix
@@ -1,13 +1,14 @@
-{ lib
-, buildDotnetModule
-, fetchFromGitHub
-, dotnetCorePackages
-, wrapGAppsHook3
-, copyDesktopItems
-, gtk3
-, libnotify
-, makeDesktopItem
-, stdenv
+{
+  lib,
+  buildDotnetModule,
+  fetchFromGitHub,
+  dotnetCorePackages,
+  wrapGAppsHook3,
+  copyDesktopItems,
+  gtk3,
+  libnotify,
+  makeDesktopItem,
+  stdenv,
 }:
 
 buildDotnetModule rec {
@@ -35,9 +36,15 @@ buildDotnetModule rec {
 
   nugetDeps = ./deps.json;
 
-  nativeBuildInputs = [ wrapGAppsHook3 copyDesktopItems ];
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    copyDesktopItems
+  ];
 
-  runtimeDeps = [ gtk3 libnotify ];
+  runtimeDeps = [
+    gtk3
+    libnotify
+  ];
 
   desktopItems = [
     (makeDesktopItem {
@@ -62,7 +69,10 @@ buildDotnetModule rec {
     homepage = "https://picoe.ca/products/pablodraw";
     license = licenses.mit;
     mainProgram = "PabloDraw";
-    maintainers = with maintainers; [ aleksana kip93 ];
+    maintainers = with maintainers; [
+      aleksana
+      kip93
+    ];
     platforms = platforms.all;
     broken = stdenv.hostPlatform.isDarwin; # Eto.Platform.Mac64 not found in nugetSource
   };
