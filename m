From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] famistudio: stdenv -> stdenvNoCC
Date: Fri, 20 Dec 2024 12:59:46 +0000
Message-ID: <366804.patch.b3564df51c1e@nixpkgs.nixlore.dev>
In-Reply-To: <366804@nixpkgs.nixlore.dev>
References: <366804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366804/commits/b3564df51c1e2c4b7b507f206aafe633ddabf168
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/famistudio/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fa/famistudio/package.nix b/pkgs/by-name/fa/famistudio/package.nix
index 9961002befab..ea767ab610d6 100644
--- a/pkgs/by-name/fa/famistudio/package.nix
+++ b/pkgs/by-name/fa/famistudio/package.nix
@@ -1,5 +1,5 @@
 {
-  stdenv,
+  stdenvNoCC,
   lib,
   buildDotnetModule,
   dotnetCorePackages,
@@ -17,12 +17,12 @@
 
 let
   csprojName =
-    if stdenv.hostPlatform.isLinux then
+    if stdenvNoCC.hostPlatform.isLinux then
       "FamiStudio.Linux"
-    else if stdenv.hostPlatform.isDarwin then
+    else if stdenvNoCC.hostPlatform.isDarwin then
       "FamiStudio.Mac"
     else
-      throw "Don't know how to build FamiStudio for ${stdenv.hostPlatform.system}";
+      throw "Don't know how to build FamiStudio for ${stdenvNoCC.hostPlatform.system}";
 in
 buildDotnetModule (finalAttrs: {
   pname = "famistudio";
@@ -37,7 +37,7 @@ buildDotnetModule (finalAttrs: {
 
   postPatch =
     let
-      libname = library: "${library}${stdenv.hostPlatform.extensions.sharedLibrary}";
+      libname = library: "${library}${stdenvNoCC.hostPlatform.extensions.sharedLibrary}";
       buildNativeWrapper =
         args:
         callPackage ./build-native-wrapper.nix (
@@ -50,7 +50,7 @@ buildDotnetModule (finalAttrs: {
       nativeWrapperToReplaceFormat =
         args:
         let
-          libPrefix = lib.optionalString stdenv.hostPlatform.isLinux "lib";
+          libPrefix = lib.optionalString stdenvNoCC.hostPlatform.isLinux "lib";
         in
         {
           package = buildNativeWrapper args;
@@ -71,14 +71,14 @@ buildDotnetModule (finalAttrs: {
             ourName = "librtmidi";
           }
         ]
-        ++ lib.optionals stdenv.hostPlatform.isLinux [
+        ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
           {
             package = openal;
             expectedName = "libopenal32";
             ourName = "libopenal";
           }
         ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
           {
             package = portaudio;
             expectedName = "libportaudio.2";
@@ -133,7 +133,7 @@ buildDotnetModule (finalAttrs: {
   dotnet-runtime = dotnetCorePackages.runtime_8_0;
   dotnetFlags = [ "-p:TargetFramework=net8.0" ];
 
-  runtimeDeps = lib.optionals stdenv.hostPlatform.isLinux [
+  runtimeDeps = lib.optionals stdenvNoCC.hostPlatform.isLinux [
     libglvnd
   ];
 
