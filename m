From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actual-server: clean up
Date: Thu, 19 Jun 2025 18:06:03 +0000
Message-ID: <418218.patch.014cdc943725@nixpkgs.nixlore.dev>
In-Reply-To: <418218@nixpkgs.nixlore.dev>
References: <418218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418218/commits/014cdc943725808748b2025187682e162c5eaf4c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actual-server/package.nix | 44 ++++++++---------------
 1 file changed, 15 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
index 4d3e8ac3fa39..3528ec304fbc 100644
--- a/pkgs/by-name/ac/actual-server/package.nix
+++ b/pkgs/by-name/ac/actual-server/package.nix
@@ -9,17 +9,9 @@
   nixosTests,
 }:
 let
+  nodejs = nodejs_22;
   yarn-berry = yarn-berry_4;
-  version = "25.6.1";
-  src = fetchFromGitHub {
-    name = "actualbudget-actual-source";
-    owner = "actualbudget";
-    repo = "actual";
-    tag = "v${version}";
-    hash = "sha256-+6rMfFmqm7HLYMgmiG+DE2bH5WkIZxwTiy2L/CdZYEI=";
-  };
   translations = fetchFromGitHub {
-    name = "actualbudget-translations-source";
     owner = "actualbudget";
     repo = "translations";
     # Note to updaters: this repo is not tagged, so just update this to the Git
@@ -27,29 +19,33 @@ let
     rev = "207279d37dbefd555e1470cd1c5a840c469ca672";
     hash = "sha256-oojADl5LaeO44+j4j/MpCs4c0Td4RwrBtqNB6ZEcELo=";
   };
-
 in
 stdenv.mkDerivation (finalAttrs: {
-  srcs = [
-    src
-    translations
-  ];
-  sourceRoot = "${src.name}/";
+  pname = "actual-server";
+  version = "25.6.1";
+
+  src = fetchFromGitHub {
+    owner = "actualbudget";
+    repo = "actual";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+6rMfFmqm7HLYMgmiG+DE2bH5WkIZxwTiy2L/CdZYEI=";
+  };
 
   nativeBuildInputs = [
     yarn-berry
-    nodejs_22
+    nodejs
     yarn-berry.yarnBerryConfigHook
-    (python3.withPackages (ps: [ ps.setuptools ])) # Used by node-gyp
+    (python3.withPackages (ps: [ ps.distutils ])) # Used by node-gyp
     makeWrapper
   ];
+
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
     NODE_JQ_SKIP_INSTALL_BINARY = "true";
   };
 
   postPatch = ''
-    ln -sv ../../../${translations.name} ./packages/desktop-client/locale
+    cp -r ${translations} ./packages/desktop-client/locale
 
     patchShebangs --build ./bin ./packages/*/bin
 
@@ -65,8 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    export HOME=$(mktemp -d)
-
     yarn build:server
     yarn workspace @actual-app/sync-server build
 
@@ -79,9 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-mL4rIBJsx0wSAy1hY9fC0DyGLZOnvXhkFTlxQfK0Dfc=";
   };
 
-  pname = "actual-server";
-  inherit version src;
-
   installPhase = ''
     runHook preInstall
 
@@ -91,16 +82,11 @@ stdenv.mkDerivation (finalAttrs: {
     cp ./packages/desktop-client/package.json $out/lib/actual/packages/desktop-client
     cp -r packages/desktop-client/build $out/lib/actual/packages/desktop-client/build
 
-    # Re-create node_modules/ to contain just production packages required for
-    # sync-server itself, using existing offline cache. This will also now build
-    # binaries.
-    export HOME=$(mktemp -d)
-
     yarn workspaces focus @actual-app/sync-server --production
     rm -r node_modules/.bin
     cp -r ./node_modules $out/lib/actual/
 
-    makeWrapper ${lib.getExe nodejs_22} "$out/bin/actual-server" \
+    makeWrapper ${lib.getExe nodejs} "$out/bin/actual-server" \
       --add-flags "$out/lib/actual/packages/sync-server/bin/actual-server.js" \
       --set NODE_PATH "$out/actual/lib/node_modules"
 
