From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gancioPlugins.telegram-bridge: remove mkYarnPackage usage
Date: Sat, 14 Sep 2024 21:52:02 +0000
Message-ID: <341917.patch.10959a82889b@nixpkgs.nixlore.dev>
In-Reply-To: <341917@nixpkgs.nixlore.dev>
References: <341917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341917/commits/10959a82889bc2a8d50bf8e13144f64a20ae6d86
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gancio/plugin-telegram-bridge/default.nix | 40 ++++++++++++-------
 .../plugin-telegram-bridge/package.json       | 16 --------
 2 files changed, 25 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/ga/gancio/plugin-telegram-bridge/package.json

diff --git a/pkgs/by-name/ga/gancio/plugin-telegram-bridge/default.nix b/pkgs/by-name/ga/gancio/plugin-telegram-bridge/default.nix
index 519b7a1347b0..8cd55fd38197 100644
--- a/pkgs/by-name/ga/gancio/plugin-telegram-bridge/default.nix
+++ b/pkgs/by-name/ga/gancio/plugin-telegram-bridge/default.nix
@@ -1,12 +1,15 @@
 {
-  mkYarnPackage,
-  nodejs,
+  lib,
+  stdenv,
   fetchFromGitLab,
   fetchYarnDeps,
-  lib,
+  yarnConfigHook,
+  yarnInstallHook,
+  nodejs,
 }:
-mkYarnPackage rec {
-  inherit nodejs;
+
+stdenv.mkDerivation rec {
+  pname = "gancio-plugin-telegram-bridge";
   version = "1.0.4";
 
   src = fetchFromGitLab {
@@ -17,24 +20,31 @@ mkYarnPackage rec {
     hash = "sha256-Da8PxCX1Z1dKJu9AiwdRDfb1r1P2KiZe8BClYB9Rz48=";
   };
 
+  # upstream doesn't provide a yarn.lock file
+  postPatch = ''
+    cp --no-preserve=all ${./yarn.lock} ./yarn.lock
+  '';
+
   offlineCache = fetchYarnDeps {
-    inherit yarnLock;
+    yarnLock = ./yarn.lock;
     hash = "sha256-BcRVmVA5pnFzpg2gN/nKLzENnoEdwrE0EgulDizq8Ok=";
   };
 
-  packageJSON = ./package.json;
-
-  # upstream doesn't provide a yarn.lock file
-  yarnLock = ./yarn.lock;
-
-  doDist = false;
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnInstallHook
+    nodejs
+  ];
 
   postInstall = ''
-    rmdir $out/bin
-    ln -s $out/libexec/gancio-plugin-telegram/deps/gancio-plugin-telegram/index.js $out/
-    ln -s $out/libexec/gancio-plugin-telegram/node_modules $out/
+    ln -s "$out/lib/node_modules/gancio-plugin-telegram/index.js" "$out/index.js"
+    ln -s "$out/lib/node_modules/gancio-plugin-telegram/node_modules" "$out/node_modules"
   '';
 
+  passthru = {
+    inherit nodejs;
+  };
+
   meta = {
     description = "Telegram bridge for Gancio, republishes content to Telegram channels or groups";
     homepage = "https://framagit.org/bcn.convocala/gancio-plugin-telegram-bridge";
diff --git a/pkgs/by-name/ga/gancio/plugin-telegram-bridge/package.json b/pkgs/by-name/ga/gancio/plugin-telegram-bridge/package.json
deleted file mode 100644
index 83e9d58228a6..000000000000
--- a/pkgs/by-name/ga/gancio/plugin-telegram-bridge/package.json
+++ /dev/null
@@ -1,16 +0,0 @@
-{
-  "name": "gancio-plugin-telegram",
-  "version": "1.0.1",
-  "description": "Telegram bridge plugin for Gancio",
-  "main": "index.js",
-  "scripts": {
-    "test": "echo \"Error: no test specified\" && exit 1"
-  },
-  "author": "",
-  "license": "AGPL-3.0-or-later",
-  "dependencies": {
-    "telegraf": "^4.8.5",
-    "dompurify": "^3.0.2",
-    "jsdom": "^21.1.0"
-  }
-}
