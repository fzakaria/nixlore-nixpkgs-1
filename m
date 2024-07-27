From: "Peter Tri Ho" <mail@petertriho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fish-lsp: 1.0.7 -> 1.0.8
Date: Sat, 27 Jul 2024 04:19:57 +0000
Message-ID: <330320.patch.fbd53f91dea4@nixpkgs.nixlore.dev>
In-Reply-To: <330320@nixpkgs.nixlore.dev>
References: <330320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330320/commits/fbd53f91dea4c54f846c4c11be51b0b49e508b82
X-GitHub-Login: petertriho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish-lsp/package.json | 58 +++++++++++++--------------
 pkgs/by-name/fi/fish-lsp/package.nix  | 52 ++++++++++++++++++------
 2 files changed, 66 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/fi/fish-lsp/package.json b/pkgs/by-name/fi/fish-lsp/package.json
index 2fdcc6cb40dd..e6bb8d497f6c 100644
--- a/pkgs/by-name/fi/fish-lsp/package.json
+++ b/pkgs/by-name/fi/fish-lsp/package.json
@@ -1,8 +1,8 @@
 {
   "author": "ndonfris",
-  "license": "Apache-2.0",
+  "license": "MIT",
   "name": "fish-lsp",
-  "version": "1.0.7",
+  "version": "1.0.8",
   "description": "LSP implementation for fish/fish-shell",
   "keywords": [
     "lsp",
@@ -17,52 +17,43 @@
     "url": "https://github.com/ndonfris/fish-lsp.git"
   },
   "bin": "./bin/fish-lsp",
-  "main": "./out/out.js",
+  "man": "./docs/man/fish-lsp.1",
   "directories": {
     "man": "./docs/man/fish-lsp.1",
     "bin": "./bin/fish-lsp"
   },
-  "typings": "./out/server.d.ts",
   "scripts": {
-    "setup": "yarn run sh:setup",
-    "preinstall": "yarn install --ignore-scripts",
-    "postinstall": "yarn run sh:build-wasm && yarn run sh:build-time && yarn run compile && yarn run sh:relink && yarn run sh:build-completions",
+    "prepare": "husky",
+    "setup": "run-s sh:build-time sh:build-logs sh:build-wasm",
+    "preinstall": "yarn install --ignore-scripts --no-progress",
+    "postinstall": "run-s setup compile sh:relink sh:build-completions",
+    "compile": "tsc -b",
+    "watch": "tsc -b -w",
     "sh:build-completions": "fish ./scripts/build-completions.fish",
     "sh:build-logs": "fish ./scripts/build-logs.fish",
     "sh:build-time": "fish ./scripts/build-time.fish",
-    "sh:setup": "fish ./scripts/setup.fish",
     "sh:build-wasm": "fish ./scripts/build-fish-wasm.fish",
     "sh:relink": "fish ./scripts/relink-locally.fish",
-    "pre:clean": "yarn exec rimraf lib *.tsbuildinfo out",
-    "clean": "yarn run pre:clean && yarn install",
-    "clean-nodemodules": "yarn rimraf out *.tsbuildinfo node_modules",
-    "clean:all": "yarn exec rimraf out *.tsbuildinfo node_modules tree-sitter-fish.wasm",
-    "fresh": "yarn run clean:all && yarn install && yarn run setup",
-    "pretest-hook": "yarn clean:all && yarn install --ignore-scripts && yarn run sh:setup",
-    "test-hook": "yarn jest document.test.ts tree-sitter.test.ts node-types.test.ts fish-syntax-node.test.ts exec.test.ts logger.test.ts test-data/parser.test.ts snippets.test.ts completion-startup-config.test.ts formatting.test.ts executeHandler.test.ts fileOperations.test.ts diagnostics.test.ts",
-    "test": "jest",
-    "compile": "yarn tsc -b",
-    "watch": "yarn tsc -b -w",
-    "refactor": "yarn knip",
-    "lint:verbose": "yarn run prelint && yarn eslint .",
-    "lint": "yarn eslint . --fix",
-    "prelint": "yarn clean:all && yarn install --ignore-scripts && yarn run sh:setup",
+    "clean:all": "rimraf out *.tsbuildinfo node_modules tree-sitter-fish.wasm logs.txt",
+    "clean": "rimraf out node_modules",
+    "test": "env -i HOME=$HOME PATH=$PATH NODE_ENV=test jest",
+    "refactor": "knip",
+    "lint:check": "eslint . --ext .ts",
+    "lint:fix": "eslint . --ext .ts --fix ",
+    "lint:check-fix": "eslint . --ext .ts --fix-dry-run",
     "generate-man-page": "mkdir -p ./docs/man && cat docs/MAN_FILE.md | npx marked-man --date \"$(date +'%e %B %+4Y')\"  --manual fish-lsp --section 1 --name fish-lsp > ./docs/man/fish-lsp.1"
   },
-  "man": "./docs/man/fish-lsp.1",
   "enabledApiProposals": [
     "inlineCompletions"
   ],
+  "lint-staged": {
+    "**/*.ts": [
+      "eslint --fix"
+    ]
+  },
   "eslintIgnore": [
     "!.eslintrc.cjs"
   ],
-  "husky": {
-    "hooks": {
-      "pre-commit": "yarn run clean",
-      "pre-push": "yarn lint",
-      "post-merge": "yarn"
-    }
-  },
   "contributes": {
     "commands": [
       {
@@ -88,7 +79,6 @@
     "colors": "^1.4.0",
     "commander": "^12.0.0",
     "deepmerge": "^4.3.1",
-    "husky": "^9.0.11",
     "marked-man": "^1.3.5",
     "tree-sitter": "^0.21.0",
     "tsc": "^2.0.4",
@@ -101,6 +91,8 @@
     "zod": "^3.23.6"
   },
   "devDependencies": {
+    "@commitlint/cli": "^19.3.0",
+    "@commitlint/config-conventional": "^19.2.2",
     "@tsconfig/node-lts": "^20.1.3",
     "@types/chai": "^4.3.14",
     "@types/jest": "^29.5.12",
@@ -115,8 +107,12 @@
     "eslint-plugin-n": "^15.0.0",
     "eslint-plugin-promise": "^6.0.0",
     "fast-glob": "^3.3.2",
+    "husky": "^9.0.11",
     "jest": "^29.7.0",
     "knip": "^5.7.0",
+    "lint-staged": "^15.2.7",
+    "npm-run-all": "^4.1.5",
+    "pinst": "^3.0.0",
     "rimraf": "^5.0.5",
     "tree-sitter-cli": "^0.22.2",
     "tree-sitter-fish": "https://github.com/ram02z/tree-sitter-fish",
diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
index 29e9139cbd7e..567405333f1e 100644
--- a/pkgs/by-name/fi/fish-lsp/package.nix
+++ b/pkgs/by-name/fi/fish-lsp/package.nix
@@ -1,49 +1,75 @@
 {
-  lib,
-  mkYarnPackage,
   fetchFromGitHub,
   fetchYarnDeps,
   fish,
   fixup-yarn-lock,
+  installShellFiles,
+  lib,
+  makeWrapper,
+  mkYarnPackage,
+  nix-update-script,
   nodejs,
+  which,
   yarn,
 }:
-mkYarnPackage
-rec {
+mkYarnPackage rec {
   pname = "fish-lsp";
-  version = "1.0.7";
+  version = "1.0.8";
+
   src = fetchFromGitHub {
     owner = "ndonfris";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-Np7ELQxHqSnkzVkASYSyO9cTiO1yrakDuK88kkACNAI=";
+    sha256 = "sha256-Lc2AmvcLdgPoLyT/6bPCI/pkb4x6M6XilZDr8IxKeHc=";
   };
+
+  packageJSON = ./package.json;
+
   offlineCache = fetchYarnDeps {
     yarnLock = src + "/yarn.lock";
-    hash = "sha256-hmaLWO1Sj+2VujrGD2A+COfVE2D+tCnxyojjq1512K4=";
+    hash = "sha256-hHw7DbeqaCapqx4dK5Y3sPut94ist9JOU8g9dd6gBdo=";
   };
+
   nativeBuildInputs = [
     fish
     fixup-yarn-lock
+    installShellFiles
+    makeWrapper
     nodejs
+    which
     yarn
   ];
+
   buildPhase = ''
     runHook preBuild
-    wasm_file=$(find node_modules -type f -a -name tree-sitter-fish.wasm)
-    cp -f $wasm_file ./deps/fish-lsp
-    yarn run sh:build-time
+
+    export fish_wasm_file=$(find node_modules -type f -a -name tree-sitter-fish.wasm | xargs realpath)
+    yarn setup
     yarn --offline compile
-    yarn run sh:relink
-    # yarn run sh:build-completions
+
     runHook postBuild
   '';
 
+  postInstall = ''
+    makeWrapper ${lib.getExe nodejs} "$out/bin/fish-lsp" \
+      --add-flags "$out/libexec/fish-lsp/deps/fish-lsp/out/cli.js"
+
+    installShellCompletion --cmd fish-lsp \
+      --fish <($out/bin/fish-lsp complete --fish)
+  '';
+
+  doDist = false;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "LSP implementation for the fish shell language";
     homepage = "https://github.com/ndonfris/fish-lsp";
     license = lib.licenses.mit;
     mainProgram = "fish-lsp";
-    maintainers = with lib.maintainers; [gungun974];
+    maintainers = with lib.maintainers; [
+      gungun974
+      petertriho
+    ];
   };
 }
