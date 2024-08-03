From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotenv-cli: remove usage of mkYarnPackage
Date: Sat, 03 Aug 2024 04:00:41 +0000
Message-ID: <331909.patch.1130d8c4bc7b@nixpkgs.nixlore.dev>
In-Reply-To: <331909@nixpkgs.nixlore.dev>
References: <331909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331909/commits/1130d8c4bc7b6776501808a72529cda5a28ed888
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotenv-cli/package.json | 26 -------------------------
 pkgs/by-name/do/dotenv-cli/package.nix  | 19 +++++++++++++-----
 2 files changed, 14 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/do/dotenv-cli/package.json

diff --git a/pkgs/by-name/do/dotenv-cli/package.json b/pkgs/by-name/do/dotenv-cli/package.json
deleted file mode 100644
index 3ad9bff441a1..000000000000
--- a/pkgs/by-name/do/dotenv-cli/package.json
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  "name": "dotenv-cli",
-  "description": "A global executable to run applications with the ENV variables loaded by dotenv",
-  "version": "7.4.3",
-  "author": "entropitor",
-  "bin": {
-    "dotenv": "./cli.js"
-  },
-  "dependencies": {
-    "cross-spawn": "^7.0.3",
-    "dotenv": "^16.3.0",
-    "dotenv-expand": "^10.0.0",
-    "minimist": "^1.2.6"
-  },
-  "devDependencies": {
-    "standard": "^16.0.4"
-  },
-  "license": "MIT",
-  "main": "index.js",
-  "preferGlobal": true,
-  "repository": "entropitor/dotenv-cli",
-  "scripts": {
-    "lint": "standard"
-  },
-  "resolutions": {}
-}
diff --git a/pkgs/by-name/do/dotenv-cli/package.nix b/pkgs/by-name/do/dotenv-cli/package.nix
index 298fb07118c1..8ca6297020bc 100644
--- a/pkgs/by-name/do/dotenv-cli/package.nix
+++ b/pkgs/by-name/do/dotenv-cli/package.nix
@@ -1,10 +1,14 @@
 {
   lib,
-  mkYarnPackage,
+  stdenv,
   fetchYarnDeps,
   fetchFromGitHub,
-  nix-update-script
-}: mkYarnPackage rec {
+  yarnConfigHook,
+  npmHooks,
+  nodejs,
+  nix-update-script,
+}:
+stdenv.mkDerivation rec {
   pname = "dotenv-cli";
   version = "7.4.3";
 
@@ -15,12 +19,17 @@
     hash = "sha256-kR9LSHvbvKLuJBGrsmYMeqF3s8SF+/99OeNlKp9azI8=";
   };
 
-  packageJSON = ./package.json;
-  offlineCache = fetchYarnDeps {
+  yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/yarn.lock";
     hash = "sha256-Sx5DHUAXquqMqJgvhvHcRPqkfWN49+6icUQIos6OHCg=";
   };
 
+  nativeBuildInputs = [
+    yarnConfigHook
+    npmHooks.npmInstallHook
+    nodejs
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
