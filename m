From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awakened-poe-trade: switch to finalAttrs and appimageTools.wrapType2, add knownVulnerabilities
Date: Sun, 22 Nov 2026 18:45:47 +0000
Message-ID: <591813.patch.beae9052f27e@nixpkgs.nixlore.dev>
In-Reply-To: <591813@nixpkgs.nixlore.dev>
References: <591813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591813/commits/beae9052f27e5a039a3a437ecd9bff7073102ab5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4
---
 .../by-name/aw/awakened-poe-trade/package.nix | 60 ++++++++-----------
 1 file changed, 24 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/aw/awakened-poe-trade/package.nix b/pkgs/by-name/aw/awakened-poe-trade/package.nix
index b9f29706da31..a64654465477 100644
--- a/pkgs/by-name/aw/awakened-poe-trade/package.nix
+++ b/pkgs/by-name/aw/awakened-poe-trade/package.nix
@@ -1,18 +1,15 @@
 {
   lib,
   fetchurl,
-  stdenv,
   appimageTools,
   makeWrapper,
-  electron,
   libxtst,
   libxt,
-
   nix-update-script,
   commandLineArgs ? [ ],
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "awakened-poe-trade";
   version = "3.30.103";
 
@@ -21,47 +18,30 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8O6uWAjkNuTM224U8tnAST84Pa7GHTNqsUjdY5KbBlI=";
   };
 
-  passthru = {
-    appImageContents = appimageTools.extract {
-      inherit (finalAttrs) pname src version;
-    };
-
-    updateScript = nix-update-script { };
-  };
-
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
+  extraPkgs = _: [
+    libxtst
+    libxt
+  ];
 
   nativeBuildInputs = [ makeWrapper ];
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin $out/share/awakened-poe-trade $out/share/applications
-
-    cp -a ${finalAttrs.passthru.appImageContents}/{locales,resources} $out/share/awakened-poe-trade
-    cp -a ${finalAttrs.passthru.appImageContents}/awakened-poe-trade.desktop $out/share/applications/
-    cp -a ${finalAttrs.passthru.appImageContents}/usr/share/icons $out/share
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications
+    cp -a ${finalAttrs.contents}/awakened-poe-trade.desktop $out/share/applications/
+    cp -a ${finalAttrs.contents}/usr/share/icons $out/share
 
     substituteInPlace $out/share/applications/awakened-poe-trade.desktop \
       --replace-fail 'Exec=AppRun' 'Exec=awakened-poe-trade ${lib.escapeShellArgs commandLineArgs}'
 
-    runHook postInstall
+    ${lib.optionalString (commandLineArgs != [ ]) ''
+      wrapProgram $out/bin/awakened-poe-trade \
+        --add-flags ${lib.escapeShellArgs commandLineArgs}
+    ''}
   '';
 
-  postFixup = ''
-    makeWrapper ${lib.getExe electron} $out/bin/awakened-poe-trade \
-      --add-flags $out/share/awakened-poe-trade/resources/app.asar \
-      ${
-        lib.optionalString (commandLineArgs != [ ]) "--add-flags ${lib.escapeShellArgs commandLineArgs}"
-      } \
-      --prefix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath [
-          libxtst
-          libxt
-        ]
-      }"
-  '';
+  passthru = {
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Path of Exile trading app for price checking";
@@ -74,5 +54,13 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = with lib.platforms; linux;
     mainProgram = "awakened-poe-trade";
+    # Upstream bundles an EOL Electron and only supports the AppImage on Linux.
+    # Nixpkgs' Electron can't be used: 41-43 break the overlay's input
+    # passthrough, and 44+ removed the sync clipboard API that price-check needs.
+    # Switch back to nixpkgs `electron` once upstream moves to a supported version.
+    # https://github.com/SnosMe/awakened-poe-trade/issues/1970
+    knownVulnerabilities = [
+      "Uses vendored Electron 40.10.6, which is EOL"
+    ];
   };
 })
