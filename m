From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mermaid-cli: format with nixfmt
Date: Fri, 16 Aug 2024 16:34:20 +0000
Message-ID: <335153.patch.3d2047f4e983@nixpkgs.nixlore.dev>
In-Reply-To: <335153@nixpkgs.nixlore.dev>
References: <335153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335153/commits/3d2047f4e983a9e0860023bb0ae792197f3e0f01
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mermaid-cli/package.nix | 46 ++++++++++++++-----------
 1 file changed, 25 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/me/mermaid-cli/package.nix b/pkgs/by-name/me/mermaid-cli/package.nix
index a11b5504bca5..1678bbd58e85 100644
--- a/pkgs/by-name/me/mermaid-cli/package.nix
+++ b/pkgs/by-name/me/mermaid-cli/package.nix
@@ -1,12 +1,13 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchYarnDeps
-, makeWrapper
-, nodejs
-, fixup-yarn-lock
-, yarn
-, chromium
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  makeWrapper,
+  nodejs,
+  fixup-yarn-lock,
+  yarn,
+  chromium,
 }:
 
 stdenv.mkDerivation rec {
@@ -25,7 +26,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-SfRzn5FxO+Ls+ne7ay3tySNLr+awEJ9fo/nwcAY11qA=";
   };
 
-  nativeBuildInputs  = [
+  nativeBuildInputs = [
     makeWrapper
     nodejs
     fixup-yarn-lock
@@ -52,22 +53,25 @@ stdenv.mkDerivation rec {
     runHook postBuild
   '';
 
-  installPhase = ''
-    runHook preInstall
+  installPhase =
+    ''
+      runHook preInstall
 
-    yarn --offline --production install
+      yarn --offline --production install
 
-    mkdir -p "$out/lib/node_modules/@mermaid-js/mermaid-cli"
-    cp -r . "$out/lib/node_modules/@mermaid-js/mermaid-cli"
+      mkdir -p "$out/lib/node_modules/@mermaid-js/mermaid-cli"
+      cp -r . "$out/lib/node_modules/@mermaid-js/mermaid-cli"
 
-    makeWrapper "${nodejs}/bin/node" "$out/bin/mmdc" \
-  '' + lib.optionalString (lib.meta.availableOn stdenv.hostPlatform chromium) ''
+      makeWrapper "${nodejs}/bin/node" "$out/bin/mmdc" \
+    ''
+    + lib.optionalString (lib.meta.availableOn stdenv.hostPlatform chromium) ''
       --set PUPPETEER_EXECUTABLE_PATH '${lib.getExe chromium}' \
-  '' + ''
-      --add-flags "$out/lib/node_modules/@mermaid-js/mermaid-cli/src/cli.js"
+    ''
+    + ''
+        --add-flags "$out/lib/node_modules/@mermaid-js/mermaid-cli/src/cli.js"
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
   meta = {
     description = "Generation of diagrams from text in a similar manner as markdown";
