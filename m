From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettierd: remove mkYarnPackage usage
Date: Sat, 14 Sep 2024 18:59:54 +0000
Message-ID: <341902.patch.bda399c7e842@nixpkgs.nixlore.dev>
In-Reply-To: <341902@nixpkgs.nixlore.dev>
References: <341902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341902/commits/bda399c7e8427a9f3ebae43804f4b2e3107fa45c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettierd/package.json | 45 --------------------------
 pkgs/by-name/pr/prettierd/package.nix  | 42 +++++++++++-------------
 2 files changed, 18 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/by-name/pr/prettierd/package.json

diff --git a/pkgs/by-name/pr/prettierd/package.json b/pkgs/by-name/pr/prettierd/package.json
deleted file mode 100644
index 085e4ab73f7c..000000000000
--- a/pkgs/by-name/pr/prettierd/package.json
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  "name": "@fsouza/prettierd",
-  "version": "0.25.3",
-  "description": "prettier, as a daemon",
-  "bin": {
-    "prettierd": "./bin/prettierd"
-  },
-  "scripts": {
-    "prepare": "yarn build",
-    "build": "tsc -b",
-    "run": "node bin/prettierd",
-    "start": "node bin/prettierd start",
-    "prettier:check": "prettier --check .",
-    "prettier:fix": "prettier --write ."
-  },
-  "repository": {
-    "type": "git",
-    "url": "git+https://github.com/fsouza/prettierd.git"
-  },
-  "author": "Francisco Souza",
-  "license": "ISC",
-  "bugs": {
-    "url": "https://github.com/fsouza/prettierd/issues"
-  },
-  "homepage": "https://github.com/fsouza/prettierd",
-  "devDependencies": {
-    "@types/node": "^20.12.7",
-    "@types/prettier": "^3.0.0",
-    "typescript": "^5.4.5"
-  },
-  "dependencies": {
-    "core_d": "^6.1.0",
-    "prettier": "^3.2.5"
-  },
-  "files": [
-    "bin",
-    "dist",
-    "LICENSE",
-    "README.md"
-  ],
-  "optionalDependencies": {
-    "@babel/parser": "^7.24.4",
-    "@typescript-eslint/typescript-estree": "^7.6.0"
-  }
-}
diff --git a/pkgs/by-name/pr/prettierd/package.nix b/pkgs/by-name/pr/prettierd/package.nix
index 1025a90fbd37..9fcfe5c2b298 100644
--- a/pkgs/by-name/pr/prettierd/package.nix
+++ b/pkgs/by-name/pr/prettierd/package.nix
@@ -1,55 +1,49 @@
 {
   lib,
-  mkYarnPackage,
+  stdenv,
   fetchFromGitHub,
-  makeWrapper,
-  nodejs,
   fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  yarnInstallHook,
+  nodejs,
 }:
-mkYarnPackage rec {
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "prettierd";
   version = "0.25.3";
 
   src = fetchFromGitHub {
     owner = "fsouza";
     repo = "prettierd";
-    rev = "v${version}";
+    rev = "refs/tags/v${finalAttrs.version}";
     hash = "sha256-3lvFZ5/p+1kPnHIR2PlQtCY3SVo1rs8IuBigLaabxAE=";
   };
 
   offlineCache = fetchYarnDeps {
-    yarnLock = src + "/yarn.lock";
+    yarnLock = finalAttrs.src + "/yarn.lock";
     hash = "sha256-Ti2b102pzUKB6Xy3LwZ7DlrnW0cRscgNLTUIAKz+6Us=";
   };
 
-  packageJSON = ./package.json;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildPhase = ''
-    runHook preBuild
-    export HOME=$(mktemp -d)
-    yarn --offline build
-    runHook postBuild
-  '';
-
-  # prettierd needs to be wrapped with nodejs so that it can be executed
-  postInstall = ''
-    wrapProgram "$out/bin/prettierd" --prefix PATH : "${nodejs}/bin"
-  '';
+  strictDeps = true;
 
-  doDist = false;
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    nodejs
+  ];
 
   meta = {
     mainProgram = "prettierd";
     description = "Prettier, as a daemon, for improved formatting speed";
     homepage = "https://github.com/fsouza/prettierd";
     license = lib.licenses.isc;
-    changelog = "https://github.com/fsouza/prettierd/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/fsouza/prettierd/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     platforms = with lib.platforms; linux ++ darwin;
     maintainers = with lib.maintainers; [
       NotAShelf
       n3oney
     ];
   };
-}
+})
