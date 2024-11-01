From: "Guillaume Desforges" <guillaume.desforges.pro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marp-cli: 3.4.0 -> 4.0.0
Date: Fri, 01 Nov 2024 18:30:58 +0000
Message-ID: <352948.patch.786b606d11b6@nixpkgs.nixlore.dev>
In-Reply-To: <352948@nixpkgs.nixlore.dev>
References: <352948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352948/commits/786b606d11b6436a4ec54dae848b51afd107ade3
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/marp/default.nix | 73 +++++--------------------
 1 file changed, 15 insertions(+), 58 deletions(-)

diff --git a/pkgs/tools/typesetting/marp/default.nix b/pkgs/tools/typesetting/marp/default.nix
index 2412935a0f9d..f323f207530a 100644
--- a/pkgs/tools/typesetting/marp/default.nix
+++ b/pkgs/tools/typesetting/marp/default.nix
@@ -1,69 +1,26 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchYarnDeps
-, makeWrapper
-, nodejs
-, fixup-yarn-lock
-, yarn
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+buildNpmPackage rec {
   pname = "marp-cli";
-  version = "3.4.0";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "marp-team";
-    repo = "marp-cli";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-azscuPkQ9/xcQtBg+5pJigXSQQVtBGvbd7ZwiLwU7Qo=";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-K638HwDOfHn5WiWqZKQ2r7conPpJi+UM7YpshmItWNU=";
   };
 
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-b/JyhsfXEbmM6+ajrjL65WhX9u9MEH+m1NHE6cTyf2g=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    nodejs
-    fixup-yarn-lock
-    yarn
-  ];
-
-  configurePhase = ''
-    runHook preConfigure
-
-    export HOME=$(mktemp -d)
-    yarn config --offline set yarn-offline-mirror $offlineCache
-    fixup-yarn-lock yarn.lock
-    yarn --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive install
-    patchShebangs node_modules
-
-    runHook postConfigure
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    yarn --offline build
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    yarn --offline --production install
-
-    mkdir -p $out/lib/node_modules/@marp-team/marp-cli
-    cp -r lib node_modules marp-cli.js $out/lib/node_modules/@marp-team/marp-cli/
-
-    makeWrapper "${nodejs}/bin/node" "$out/bin/marp" \
-      --add-flags "$out/lib/node_modules/@marp-team/marp-cli/marp-cli.js"
+  npmDepsHash = "sha256-sspS4rVRrfOZ6hqRKD4s5DGGjlI9RZcjwn+W0ZPaO8E=";
+  npmPackFlags = [ "--ignore-scripts" ];
+  makeCacheWritable = true;
 
-    runHook postInstall
-  '';
+  doCheck = false;
 
   meta = with lib; {
     description = "About A CLI interface for Marp and Marpit based converters";
@@ -73,4 +30,4 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = nodejs.meta.platforms;
     mainProgram = "marp";
   };
-})
+}
