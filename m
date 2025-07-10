From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] opencode: 0.1.176 -> 0.1.181
Date: Thu, 10 Jul 2025 20:51:40 +0000
Message-ID: <424150.patch.b2e07bb63370@nixpkgs.nixlore.dev>
In-Reply-To: <424150@nixpkgs.nixlore.dev>
References: <424150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424150/commits/b2e07bb63370c0ba2c85ca9dfdd962353a0a4a30
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replaced `stdenv` with `stdenvNoCC`
- Moved subpackages into main derivation to enable updating subpackages with `nix-update-script`
- Fixed version test, by providing a temporary `HOME` directory

(cherry picked from commit 1371762d80a2c4b71769d2fb32d06ac66ba568a4)
---
 pkgs/by-name/op/opencode/package.nix | 87 ++++++++++++++++------------
 1 file changed, 49 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 2c2953b3bae9..39bd8e2a3023 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   buildGoModule,
   bun,
   fetchFromGitHub,
@@ -10,21 +10,35 @@
 }:
 
 let
-  version = "0.1.176";
+  opencode-node-modules-hash = {
+    "aarch64-darwin" = "sha256-ZI4wJvBeSejhHjyRsYqpfUvJ959WU01JCW+2HIBs3Cg=";
+    "aarch64-linux" = "sha256-g/IyhBxVyU39rh2R9SfmHwBi4oMS12bo60Apbay06v0=";
+    "x86_64-darwin" = "sha256-ckWsqrwJEpL1ejrOSp5wTGwQYsDapLH3imNnSOEHQSw=";
+    "x86_64-linux" = "sha256-Q3zlrS7kuyKJReuIFqsqG5yfDuwLwBoCm0hUpJo9hSU=";
+  };
+  bun-target = {
+    "aarch64-darwin" = "bun-darwin-arm64";
+    "aarch64-linux" = "bun-linux-arm64";
+    "x86_64-darwin" = "bun-darwin-x64";
+    "x86_64-linux" = "bun-linux-x64";
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "opencode";
+  version = "0.1.181";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "opencode";
-    tag = "v${version}";
-    hash = "sha256-AKC8nAOa+33nOGSNzlQdbw2ESy+fg0j1h0k29qCCzd8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hANFrs0ihOwVbrFS0PyHyexLawpH+VzfwjG4FrOuYac=";
   };
 
-  opencode-tui = buildGoModule {
+  tui = buildGoModule {
     pname = "opencode-tui";
-    inherit version src;
-
-    sourceRoot = "source/packages/tui";
+    inherit (finalAttrs) version;
+    src = "${finalAttrs.src}/packages/tui";
 
-    vendorHash = "sha256-gkaxjMGoJfDX6QjDCn6SSyyO7/mRqYrh+IRhWeBzj48=";
+    vendorHash = "sha256-/gDzGBCRapDBpEV9x1pB3QsOX9yua2RFY3i4OAjaIqc=";
 
     subPackages = [ "cmd/opencode" ];
 
@@ -33,19 +47,13 @@ let
     ldflags = [
       "-s"
       "-w"
-      "-X=main.Version=${version}"
+      "-X=main.Version=${finalAttrs.version}"
     ];
   };
 
-  opencode-node-modules-hash = {
-    "aarch64-darwin" = "sha256-ZI4wJvBeSejhHjyRsYqpfUvJ959WU01JCW+2HIBs3Cg=";
-    "aarch64-linux" = "sha256-g/IyhBxVyU39rh2R9SfmHwBi4oMS12bo60Apbay06v0=";
-    "x86_64-darwin" = "sha256-ckWsqrwJEpL1ejrOSp5wTGwQYsDapLH3imNnSOEHQSw=";
-    "x86_64-linux" = "sha256-Q3zlrS7kuyKJReuIFqsqG5yfDuwLwBoCm0hUpJo9hSU=";
-  };
-  node_modules = stdenv.mkDerivation {
-    name = "opencode-${version}-node-modules";
-    inherit version src;
+  node_modules = stdenvNoCC.mkDerivation {
+    pname = "opencode-node_modules";
+    inherit (finalAttrs) version src;
 
     impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
       "GIT_PROXY_COMMAND"
@@ -77,25 +85,15 @@ let
     # Required else we get errors that our fixed-output derivation references store paths
     dontFixup = true;
 
-    outputHash = opencode-node-modules-hash.${stdenv.hostPlatform.system};
+    outputHash = opencode-node-modules-hash.${stdenvNoCC.hostPlatform.system};
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
 
-  modelsDevData = fetchurl {
+  models-dev-data = fetchurl {
     url = "https://models.dev/api.json";
     sha256 = "sha256-igxQOC+Hz2FnXIW/S4Px9WhRuBhcIQIHO+7U8jHU1TQ=";
   };
-  bun-target = {
-    "aarch64-darwin" = "bun-darwin-arm64";
-    "aarch64-linux" = "bun-linux-arm64";
-    "x86_64-darwin" = "bun-darwin-x64";
-    "x86_64-linux" = "bun-linux-x64";
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "opencode";
-  inherit version src;
 
   nativeBuildInputs = [ bun ];
 
@@ -104,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
   configurePhase = ''
     runHook preConfigure
 
-    cp -R ${node_modules}/node_modules .
+    cp -R ${finalAttrs.node_modules}/node_modules .
 
     runHook postConfigure
   '';
@@ -112,15 +110,15 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    export MODELS_JSON="$(cat ${modelsDevData})"
+    export MODELS_JSON="$(cat ${finalAttrs.models-dev-data})"
     bun build \
-      --define OPENCODE_VERSION="'${version}'" \
+      --define OPENCODE_VERSION="'${finalAttrs.version}'" \
       --compile \
       --minify \
-      --target=${bun-target.${stdenv.hostPlatform.system}} \
+      --target=${bun-target.${stdenvNoCC.hostPlatform.system}} \
       --outfile=opencode \
       ./packages/opencode/src/index.ts \
-      ${opencode-tui}/bin/opencode
+      ${finalAttrs.tui}/bin/opencode
 
     runHook postBuild
   '';
@@ -137,8 +135,21 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
-    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "HOME=$(mktemp -d) opencode --version";
+      inherit (finalAttrs) version;
+    };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "tui"
+        "--subpackage"
+        "node_modules"
+        "--subpackage"
+        "models-dev-data"
+      ];
+    };
   };
 
   meta = {
