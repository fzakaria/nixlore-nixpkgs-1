From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-manager: init at 1.5.2
Date: Mon, 17 Feb 2025 09:47:46 +0000
Message-ID: <372403.c2662578749@nixpkgs.nixlore.dev>
In-Reply-To: <372403@nixpkgs.nixlore.dev>
References: <372403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372403#issuecomment-2662578749
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following patch patches the bundled DepotDownloader and allows the app to find it:

```patch
diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix
index 2150e0aa82cc..537326a7d28b 100644
--- a/pkgs/by-name/bs/bs-manager/package.nix
+++ b/pkgs/by-name/bs/bs-manager/package.nix
@@ -1,14 +1,15 @@
 {
   asar,
+  autoPatchelfHook,
   dpkg,
   electron,
   fetchurl,
   lib,
   makeWrapper,
   nix-update-script,
-  stdenv,
   openssl,
-  depotdownloader,
+  stdenv,
+  zlib,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "bs-manager";
@@ -23,12 +24,26 @@ stdenv.mkDerivation (finalAttrs: {
     else
       throw "BSManager is not available for your platform";
 
+  # TODO: Package BSManager's fork of DepotDownloader and replace vendored binary at $out/opt/BSManager/resources/assets/scripts/DepotDownloader
+  # See https://github.com/Iluhadesu/DepotDownloader
+
   nativeBuildInputs = [
     asar
+    autoPatchelfHook # for vendored DepotDownloader
     dpkg
     makeWrapper
   ];
 
+  buildInputs = [
+    stdenv.cc.cc
+    zlib
+  ];
+
+  # DepotDownloader dlopen()s libssl
+  runtimeDependencies = [
+    (lib.getLib openssl)
+  ];
+
   dontConfigure = true;
   dontBuild = true;
 
@@ -40,12 +55,9 @@ stdenv.mkDerivation (finalAttrs: {
     cp -Tr usr/ $out
 
     # Some assets aren't included in the asar bundle. BSManager relies on
-    # process.resourcesPath to load some of these assets, so we can't launch
-    # the asar bundle directly
+    # process.resourcesPath to load some of these assets which we have to patch later
     asar extract $out/opt/BSManager/resources/app.asar $out/opt/BSManager/resources
-
-    # Replace vendored DepotDownloader
-    ln -sf "${lib.getExe depotdownloader}" $out/opt/BSManager/resources/assets/scripts/DepotDownloader
+    rm $out/opt/BSManager/resources/app.asar
 
     # Update desktop Exec entry
     substituteInPlace $out/share/applications/bs-manager.desktop \
@@ -60,6 +72,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  preFixup = ''
+    substituteInPlace "$out/opt/BSManager/resources/dist/main/main.js" \
+      --replace-fail "process.resourcesPath" "'$out/opt/BSManager/resources'"
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {

```
