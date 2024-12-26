From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-talk-desktop: add desktop item
Date: Thu, 26 Dec 2024 20:45:29 +0000
Message-ID: <368410.patch.cdbcbe257df9@nixpkgs.nixlore.dev>
In-Reply-To: <368410@nixpkgs.nixlore.dev>
References: <368410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368410/commits/cdbcbe257df923e45161acc67468773b09a0f9bf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7503c09dba9f3726d08bbff817457c0c028aba88)
---
 .../ne/nextcloud-talk-desktop/package.nix     | 27 ++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index b3a7d3997b19..001b490703f7 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -1,8 +1,11 @@
 {
   lib,
   stdenv,
+  fetchurl,
   fetchzip,
   autoPatchelfHook,
+  copyDesktopItems,
+  makeDesktopItem,
   nss,
   cairo,
   xorg,
@@ -31,7 +34,15 @@ stdenv.mkDerivation (finalAttrs: {
     stripRoot = false;
   };
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  icon = fetchurl {
+    url = "https://raw.githubusercontent.com/nextcloud/talk-desktop/refs/tags/v1.0.0/img/icons/icon.png";
+    hash = "sha256-DteSSuxIs0ukIJrvUO/3Mrh5F2GG5UAVvGRZUuZonkg=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+  ];
 
   buildInputs =
     [
@@ -61,6 +72,18 @@ stdenv.mkDerivation (finalAttrs: {
   # Fixes `Zygote could not fork`
   runtimeDependencies = [ systemd ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      type = "Application";
+      name = "nextcloud-talk-desktop";
+      desktopName = "Nextcloud Talk";
+      comment = finalAttrs.meta.description;
+      exec = finalAttrs.meta.mainProgram;
+      icon = "nextcloud-talk-desktop";
+      categories = [ "Chat" ];
+    })
+  ];
+
   preInstall = ''
     mkdir -p $out/bin
     mkdir -p $out/opt
@@ -73,6 +96,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Link the application in $out/bin away from contents of `preInstall`
     ln -s "$out/opt/Nextcloud Talk-linux-x64/Nextcloud Talk" $out/bin/nextcloud-talk-desktop
+    mkdir -p $out/share/icons/hicolor/512x512/apps
+    cp $icon $out/share/icons/hicolor/512x512/apps/nextcloud-talk-desktop.png
 
     runHook postInstall
   '';
