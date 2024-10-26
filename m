From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] appflowy: 0.7.2 -> 0.7.3
Date: Sat, 26 Oct 2024 19:18:44 +0000
Message-ID: <351509.patch.ba6a149bc1e6@nixpkgs.nixlore.dev>
In-Reply-To: <351509@nixpkgs.nixlore.dev>
References: <351509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351509/commits/ba6a149bc1e6beb480c1f608fbc9b4d3e9747022
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AppFlowy-IO/AppFlowy/releases/tag/0.7.3
---
 pkgs/by-name/ap/appflowy/package.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ap/appflowy/package.nix b/pkgs/by-name/ap/appflowy/package.nix
index ed142eb48b15..a1f8fe6e239d 100644
--- a/pkgs/by-name/ap/appflowy/package.nix
+++ b/pkgs/by-name/ap/appflowy/package.nix
@@ -10,7 +10,6 @@
   xdg-user-dirs,
   keybinder3,
   libnotify,
-  unzip,
 }:
 
 let
@@ -18,11 +17,11 @@ let
     rec {
       x86_64-linux = {
         urlSuffix = "linux-x86_64.tar.gz";
-        hash = "sha256-z22sBq4VVqzbRm1MerhkN0Eegm1oZnZRI/qGlHwXaJo=";
+        hash = "sha256-X+y8TcRXbNtKpCFiOX9iPzJnsCZbXYB3tNdiyQE00Ek=";
       };
       x86_64-darwin = {
         urlSuffix = "macos-universal.zip";
-        hash = "sha256-ojbkNCwWmQOL96jBaUJsJyH2T6ZrOsml/xRuOR1216M=";
+        hash = "sha256-B3CCYWWJoOVFFvjpeYjRqx9i+36+ZR7swyCjitkU3bg=";
       };
       aarch64-darwin = x86_64-darwin;
     }
@@ -31,7 +30,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "appflowy";
-  version = "0.7.2";
+  version = "0.7.3";
 
   src = fetchzip {
     url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${finalAttrs.version}/AppFlowy-${finalAttrs.version}-${dist.urlSuffix}";
@@ -39,13 +38,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     stripRoot = false;
   };
 
-  nativeBuildInputs =
-    [
-      makeWrapper
-      copyDesktopItems
-    ]
-    ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ autoPatchelfHook ]
-    ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [ unzip ];
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ] ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ autoPatchelfHook ];
 
   buildInputs = [
     gtk3
@@ -75,8 +71,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     + lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
       runHook preInstall
 
-      unzip AppFlowy-${finalAttrs.version}-${dist.urlSuffix}
-
       mkdir -p $out/{Applications,bin}
       cp -r ./AppFlowy.app $out/Applications/
 
