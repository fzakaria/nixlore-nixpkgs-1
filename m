From: "henkery" <jim@reupload.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-server: 4.16.1 -> 4.18.0
Date: Mon, 30 Oct 2023 19:54:57 +0000
Message-ID: <264431.patch.c72b4d1f9f1a@nixpkgs.nixlore.dev>
In-Reply-To: <264431@nixpkgs.nixlore.dev>
References: <264431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264431/commits/c72b4d1f9f1ab33034da4b37d23c4b3d78ac5257
X-GitHub-Login: henkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/code-server/default.nix | 21 ++++++++++++++-------
 pkgs/top-level/all-packages.nix      |  2 +-
 2 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
index 0c5cb2310852..0638ba28fb26 100644
--- a/pkgs/servers/code-server/default.nix
+++ b/pkgs/servers/code-server/default.nix
@@ -75,14 +75,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "code-server";
-  version = "4.16.1";
+  version = "4.18.0";
 
   src = fetchFromGitHub {
     owner = "coder";
     repo = "code-server";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-h4AooHHKV/EfN2S1z7CQKqnYW3uA3sKhSW4senlzjxI=";
+    hash = "sha256-qzlQinfr0Grb0XVQiwmTH6QDppKW52FexSxGle2FGAs=";
   };
 
   yarnCache = stdenv.mkDerivation {
@@ -109,12 +109,15 @@ stdenv.mkDerivation (finalAttrs: {
         xargs -I {} yarn --cwd {} \
           --ignore-scripts --ignore-engines
 
+      # can't find the file that specifies we need this but we do :/
+      yarn add @microsoft/1ds-core-js --ignore-scripts --ignore-engines
+
       runHook postBuild
     '';
 
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "sha256-vkju+oxEYrEXFAnjz/Mf1g0ZhxBALLAaRuWE0swSWwM=";
+    outputHash = "sha256-iqTtwRheyp9A+mi4NGG6w32gviIjm7gBQiDUqCneJoU=";
   };
 
   nativeBuildInputs = [
@@ -193,6 +196,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    echo '--offline true' >> .yarnrc
+
     # install code-server dependencies
     yarn --offline --ignore-scripts
 
@@ -234,7 +239,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Fetch packages for vscode
     find ./lib/vscode -name "yarn.lock" -printf "%h\n" | \
         xargs -I {} yarn --cwd {} \
-          --frozen-lockfile --ignore-scripts --ignore-engines
+          --frozen-lockfile --ignore-scripts --ignore-engines --offline
 
     # patch shebangs of everything to allow binary packages to build
     patchShebangs .
@@ -262,10 +267,10 @@ stdenv.mkDerivation (finalAttrs: {
         xargs -I {} sh -c 'jq -e ".scripts.postinstall" {}/package.json >/dev/null && yarn --cwd {} postinstall --frozen-lockfile --offline || true'
 
     # build code-server
-    yarn build
+    yarn build --offline
 
     # build vscode
-    VERSION=${finalAttrs.version} yarn build:vscode
+    VERSION=${finalAttrs.version} yarn build:vscode --offline
 
     # inject version into package.json
     jq --slurp '.[0] * .[1]' ./package.json <(
@@ -277,7 +282,7 @@ stdenv.mkDerivation (finalAttrs: {
     ) | sponge ./package.json
 
     # create release
-    yarn release
+    yarn release --offline --ignore-scripts
 
     runHook postBuild
   '';
@@ -285,6 +290,8 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    echo '--offline true' >> .yarnrc
+
     mkdir -p $out/libexec/code-server $out/bin
 
     # copy release to libexec path
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 546e6a6e66d8..d17d3fa930e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36335,7 +36335,7 @@ with pkgs;
   };
 
   code-server = callPackage ../servers/code-server {
-    nodejs = nodejs_16;
+    nodejs = nodejs_18;
     inherit (darwin.apple_sdk.frameworks) AppKit Cocoa CoreServices Security;
     inherit (darwin) cctools;
     inherit (nodePackages) node-gyp;
