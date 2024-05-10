From: "D3vil0p3r" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/76] caido: 0.33.0 -> 0.39.0 (#328499)
Date: Fri, 10 May 2024 23:53:41 +0000
Message-ID: <310701.patch.d002e0532b43@nixpkgs.nixlore.dev>
In-Reply-To: <310701@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701/commits/d002e0532b43ad5d4f81f8add14cd3376e14d7a8
X-GitHub-Login: bwkam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/ca/caido/package.nix | 102 ++++++++++++++++++++++--------
 1 file changed, 77 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ca/caido/package.nix b/pkgs/by-name/ca/caido/package.nix
index a9cfb7d460d8..97d3d5b99d3c 100644
--- a/pkgs/by-name/ca/caido/package.nix
+++ b/pkgs/by-name/ca/caido/package.nix
@@ -1,40 +1,92 @@
-{ lib
-, fetchurl
-, appimageTools
-, makeWrapper
+{
+  lib,
+  stdenv,
+  fetchurl,
+  appimageTools,
+  makeWrapper,
+  autoPatchelfHook,
+  libgcc,
+  appVariants ? [ ],
 }:
 
 let
   pname = "caido";
-  version = "0.33.0";
-  src = fetchurl {
+  appVariantList = [
+    "cli"
+    "desktop"
+  ];
+  version = "0.39.0";
+  cli = fetchurl {
+    url = "https://storage.googleapis.com/caido-releases/v${version}/caido-cli-v${version}-linux-x86_64.tar.gz";
+    hash = "sha256-I8UF2rzIKfpcrxyvDa4AReWDIHOKTCj3ERaWhG1xGG0=";
+  };
+  desktop = fetchurl {
     url = "https://storage.googleapis.com/caido-releases/v${version}/caido-desktop-v${version}-linux-x86_64.AppImage";
-    hash = "sha256-MUQ1tVcIpLrC2RKsWDqv8MBGaHfh56OxIC/ARArQjiU=";
+    hash = "sha256-KYQck2+YYPLJN3L6qchacjyVyyXR3nmJDTX5GPB4WvI=";
+  };
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version;
+    src = desktop;
+  };
+
+  wrappedDesktop = appimageTools.wrapType2 {
+    src = desktop;
+    inherit pname version;
+
+    extraPkgs = pkgs: [ pkgs.libthai ];
+
+    extraInstallCommands = ''
+      install -m 444 -D ${appimageContents}/caido.desktop -t $out/share/applications
+      install -m 444 -D ${appimageContents}/caido.png \
+        $out/share/icons/hicolor/512x512/apps/caido.png
+      source "${makeWrapper}/nix-support/setup-hook"
+      wrapProgram $out/bin/caido \
+        --set WEBKIT_DISABLE_COMPOSITING_MODE 1
+    '';
   };
-  appimageContents = appimageTools.extractType2 { inherit pname src version; };
 
-in appimageTools.wrapType2 {
-  inherit pname src version;
+  wrappedCli = stdenv.mkDerivation {
+    src = cli;
+    inherit pname version;
+
+    nativeBuildInputs = [ autoPatchelfHook ];
 
-  extraPkgs = pkgs: [ pkgs.libthai ];
+    buildInputs = [ libgcc ];
 
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/caido.desktop -t $out/share/applications
-    install -m 444 -D ${appimageContents}/caido.png \
-      $out/share/icons/hicolor/512x512/apps/caido.png
-    source "${makeWrapper}/nix-support/setup-hook"
-    wrapProgram $out/bin/${pname} \
-      --set WEBKIT_DISABLE_COMPOSITING_MODE 1
-  '';
+    sourceRoot = ".";
 
-  meta = with lib; {
+    installPhase = ''
+      runHook preInstall
+      install -m755 -D caido-cli $out/bin/caido-cli
+    '';
+  };
+
+  meta = {
     description = "Lightweight web security auditing toolkit";
     homepage = "https://caido.io/";
     changelog = "https://github.com/caido/caido/releases/tag/v${version}";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ octodi ];
-    mainProgram = "caido";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      octodi
+      d3vil0p3r
+    ];
     platforms = [ "x86_64-linux" ];
   };
-}
+
+in
+lib.checkListOfEnum "${pname}: appVariants" appVariantList appVariants (
+  if appVariants == [ "desktop" ] then
+    wrappedDesktop
+  else if appVariants == [ "cli" ] then
+    wrappedCli
+  else
+    stdenv.mkDerivation {
+      inherit pname version meta;
+      dontUnpack = true;
+      installPhase = ''
+        mkdir -p $out/bin
+        ln -s ${wrappedDesktop}/bin/caido $out/bin/caido
+        ln -s ${wrappedCli}/bin/caido-cli $out/bin/caido-cli
+      '';
+    }
+)
