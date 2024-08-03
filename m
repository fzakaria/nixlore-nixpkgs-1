From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diagnostic-languageserver: migrate from mkYarnPackage
Date: Sat, 03 Aug 2024 04:00:58 +0000
Message-ID: <331910.patch.e8a6875398a7@nixpkgs.nixlore.dev>
In-Reply-To: <331910@nixpkgs.nixlore.dev>
References: <331910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331910/commits/e8a6875398a763309440b241867a30accb9a9564
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../di/diagnostic-languageserver/package.json | 33 ------------------
 .../di/diagnostic-languageserver/package.nix  | 34 +++++++++++--------
 2 files changed, 19 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/di/diagnostic-languageserver/package.json

diff --git a/pkgs/by-name/di/diagnostic-languageserver/package.json b/pkgs/by-name/di/diagnostic-languageserver/package.json
deleted file mode 100644
index 17483d559a2f..000000000000
--- a/pkgs/by-name/di/diagnostic-languageserver/package.json
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  "name": "diagnostic-languageserver",
-  "version": "1.15.0",
-  "description": "diagnostic language server",
-  "main": "./lib/index.js",
-  "repository": "git@github.com:iamcco/diagnostic-languageserver.git",
-  "author": "iamcco <ooiss@qq.com>",
-  "license": "MIT",
-  "scripts": {
-    "build": "tsc -p ./",
-    "watch": "tsc -w -p ./"
-  },
-  "bin": {
-    "diagnostic-languageserver": "./bin/index.js"
-  },
-  "dependencies": {
-    "commander": "^5.1.0",
-    "find-up": "^4.1.0",
-    "lodash": "^4.17.15",
-    "rxjs": "^6.5.5",
-    "tempy": "^0.7.1",
-    "tslib": "^1.11.2",
-    "vscode-languageserver": "^6.1.1",
-    "vscode-languageserver-textdocument": "^1.0.1",
-    "vscode-uri": "^2.1.1"
-  },
-  "devDependencies": {
-    "@types/lodash": "^4.14.150",
-    "@types/node": "^11.11.3",
-    "ignore": "^5.1.8",
-    "typescript": "^3.8.3"
-  }
-}
diff --git a/pkgs/by-name/di/diagnostic-languageserver/package.nix b/pkgs/by-name/di/diagnostic-languageserver/package.nix
index 81d99c83ac9f..85f35db24ec9 100644
--- a/pkgs/by-name/di/diagnostic-languageserver/package.nix
+++ b/pkgs/by-name/di/diagnostic-languageserver/package.nix
@@ -1,41 +1,45 @@
 {
   lib,
-  mkYarnPackage,
+  stdenv,
   fetchYarnDeps,
   fetchFromGitHub,
-  nix-update-script
-}: mkYarnPackage rec {
+  nix-update-script,
+  yarnConfigHook,
+  yarnBuildHook,
+  npmHooks,
+  nodejs,
+}:
+stdenv.mkDerivation (finalAttrs: {
   pname = "diagnostic-languageserver";
   version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "iamcco";
     repo = "diagnostic-languageserver";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-EFkvxMvtA5L6ZiDxrZxGnNAphNn/P3ra6ZrslplScZg=";
   };
 
-  packageJSON = ./package.json;
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${src}/yarn.lock";
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
     hash = "sha256-T8ppt8EDljtMhGp9i0VleU2Nw3tJexE2ufT6C4EtAz0=";
   };
 
-  buildPhase = ''
-    runHook preBuild
-    yarn --offline build
-    runHook postBuild
-  '';
-  doDist = false;
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    npmHooks.npmInstallHook
+    nodejs
+  ];
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "General purpose Language Server that integrate with linter to support diagnostic features";
     homepage = "https://github.com/iamcco/diagnostic-languageserver";
-    changelog = "https://github.com/iamcco/diagnostic-languageserver/releases/tag/v${version}";
+    changelog = "https://github.com/iamcco/diagnostic-languageserver/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "diagnostic-languageserver";
     maintainers = with lib.maintainers; [ pyrox0 ];
   };
-}
+})
