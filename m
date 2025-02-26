From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revolt-desktop: 1.0.6 -> 1.0.8
Date: Wed, 26 Feb 2025 16:34:37 +0000
Message-ID: <385291.patch.97572ba5a7de@nixpkgs.nixlore.dev>
In-Reply-To: <385291@nixpkgs.nixlore.dev>
References: <385291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385291/commits/97572ba5a7debe4c1978b12b7fd6705559f40def
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/revolt-desktop/package.nix | 43 ++++++++++++++--------
 1 file changed, 28 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/re/revolt-desktop/package.nix b/pkgs/by-name/re/revolt-desktop/package.nix
index ecac7b49bba5..0f7d07d0893b 100644
--- a/pkgs/by-name/re/revolt-desktop/package.nix
+++ b/pkgs/by-name/re/revolt-desktop/package.nix
@@ -7,22 +7,22 @@
   makeWrapper,
   electron,
 }:
-(stdenvNoCC.mkDerivation {
+(stdenvNoCC.mkDerivation rec {
   pname = "revolt-desktop";
-  version = "1.0.6";
+  version = "1.0.8";
   dontConfigure = true;
   dontBuild = true;
-  meta = with lib; {
+  meta = {
     description = "Open source user-first chat platform";
     homepage = "https://revolt.chat/";
     changelog = "https://github.com/revoltchat/desktop/releases/tag/v${version}";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
       heyimnova
       caralice
     ];
-    platforms = platforms.linux ++ platforms.darwin;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "revolt-desktop";
   };
   nativeBuildInputs = [ makeWrapper ];
@@ -30,14 +30,27 @@
   (
     final: prev:
     let
-      inherit (prev) pname version;
+      inherit (prev) version;
     in
     if stdenvNoCC.hostPlatform.isLinux then
       {
-        src = fetchurl {
-          url = "https://github.com/revoltchat/desktop/releases/download/v${version}/Revolt-linux.AppImage";
-          hash = "sha256-Wsm6ef2Reenq3/aKGaP2yzlOuLKaxKtRHCLLMxvWUUY=";
-        };
+        src =
+          {
+            x86_64-linux = fetchurl {
+              url = "https://github.com/revoltchat/desktop/releases/download/v${version}/Revolt-${version}.AppImage";
+              hash = "sha256-L23Je5p7VmQpOLC+IfmQRk2CKKUm4rNBdsYLvqLTlRY=";
+            };
+            armv7l-linux = fetchurl {
+              url = "https://github.com/revoltchat/desktop/releases/download/v${version}/Revolt-${version}-armv7l.AppImage";
+              hash = "sha256-Qwya5tgHjMB8IJi0ueGmkzgQMQu+rlsDoWIVpl6Vj2w=";
+            };
+            aarch64-linux = fetchurl {
+              url = "https://github.com/revoltchat/desktop/releases/download/v${version}/Revolt-${version}-arm64.AppImage";
+              hash = "sha256-VQXyXaL4Ma3peO1duAlyFwkb1CRQ/4DNZhjiAnhms6I=";
+            };
+          }
+          .${stdenvNoCC.hostPlatform.system}
+            or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
 
         appimageContents = appimageTools.extractType2 { inherit (final) src pname version; };
 
@@ -53,7 +66,7 @@
           cp -a ${final.appimageContents}/usr/share/icons $out/share/icons
 
           substituteInPlace $out/share/applications/revolt-desktop.desktop \
-            --replace 'Exec=AppRun' 'Exec=revolt-desktop'
+            --replace-fail 'Exec=AppRun' 'Exec=revolt-desktop'
 
           runHook postInstall
         '';
@@ -68,8 +81,8 @@
       assert stdenvNoCC.hostPlatform.isDarwin;
       {
         src = fetchzip {
-          url = "https://github.com/revoltchat/desktop/releases/download/v${version}/Revolt-${version}-mac.zip";
-          hash = "sha256-XxmKcIfJtHfi6SahrRHMeTAuyVqiN9Yhayjis10vD2w=";
+          url = "https://github.com/revoltchat/desktop/releases/download/v${version}/Revolt-${version}-universal-mac.zip";
+          hash = "sha256-CpG1LLYYHa9ho4rotDwSS+wNIJ2z0kBPqu70xKEFg+k=";
           stripRoot = false;
         };
 
