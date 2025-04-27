From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shogihome: backport patch from upstream
Date: Sun, 27 Apr 2025 05:07:48 +0000
Message-ID: <402203.patch.3d79a4a1e26e@nixpkgs.nixlore.dev>
In-Reply-To: <402203@nixpkgs.nixlore.dev>
References: <402203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402203/commits/3d79a4a1e26e7db720cb958825f7aad3a9e99b93
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch has been merged in upstream.
https://github.com/sunfish-shogi/shogihome/commit/a075571a3bf4f536487e1212a2e7a13802dc7ec7
---
 .../shogihome/electron-builder-config.patch   | 51 -------------------
 pkgs/by-name/sh/shogihome/package.nix         | 14 ++++-
 2 files changed, 12 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shogihome/electron-builder-config.patch

diff --git a/pkgs/by-name/sh/shogihome/electron-builder-config.patch b/pkgs/by-name/sh/shogihome/electron-builder-config.patch
deleted file mode 100644
index d06eb5ab6988..000000000000
--- a/pkgs/by-name/sh/shogihome/electron-builder-config.patch
+++ /dev/null
@@ -1,51 +0,0 @@
-diff --git a/scripts/build.mjs b/scripts/build.mjs
-index ba5c7f60..2c454446 100644
---- a/scripts/build.mjs
-+++ b/scripts/build.mjs
-@@ -1,14 +1,11 @@
- /* eslint-disable no-console */
--import * as builder from "electron-builder";
- import fs from "node:fs";
- 
--const target = process.argv[2];
--
- /**
-  * @type {import('electron-builder').Configuration}
-  * @see https://www.electron.build/configuration/configuration
-  */
--const config = {
-+export default {
-   productName: "ShogiHome",
-   extraMetadata: {
-     main: "dist/packed/background.js",
-@@ -73,7 +70,7 @@ const config = {
-     },
-   },
-   linux: {
--    target: "AppImage",
-+    target: "dir",
-     fileAssociations: [
-       { name: "KIF", ext: "kif" },
-       { name: "KIFU", ext: "kifu" },
-@@ -85,21 +82,3 @@ const config = {
-   },
-   publish: null,
- };
--
--switch (target) {
--  case "portable":
--    config.win.target = "portable";
--    break;
--}
--
--builder
--  .build({
--    universal: process.platform === "darwin",
--    config,
--  })
--  .then((result) => {
--    console.log(JSON.stringify(result));
--  })
--  .catch((error) => {
--    throw error;
--  });
diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
index 4a4043b67ff6..3e67d315d25f 100644
--- a/pkgs/by-name/sh/shogihome/package.nix
+++ b/pkgs/by-name/sh/shogihome/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildNpmPackage,
   fetchFromGitHub,
+  fetchpatch,
   makeWrapper,
   electron_35,
   vulkan-loader,
@@ -29,13 +30,22 @@ buildNpmPackage (finalAttrs: {
   npmDepsHash = "sha256-OS5DR+24F98ICgQ6zL4VD231Rd5JB/gJKl+qNfnP3PE=";
 
   patches = [
-    ./electron-builder-config.patch
+    # Make it possible to load the electron-builder config without sideeffects.
+    # PR at https://github.com/sunfish-shogi/shogihome/pull/1184
+    # Should be removed next 1.22.X ShogiHome update or possibly 1.23.X.
+    (fetchpatch {
+      url = "https://github.com/sunfish-shogi/shogihome/commit/a075571a3bf4f536487e1212a2e7a13802dc7ec7.patch";
+      sha256 = "sha256-dJyaoWOC+fEufzpYenmfnblgd2C9Ymv4Cl8Y/hljY6c=";
+    })
   ];
 
   postPatch = ''
     substituteInPlace package.json \
       --replace-fail 'npm run install:esbuild && ' "" \
       --replace-fail 'npm run install:electron && ' ""
+
+    substituteInPlace .electron-builder.config.mjs \
+      --replace-fail 'AppImage' 'dir'
   '';
 
   env = {
@@ -69,7 +79,7 @@ buildNpmPackage (finalAttrs: {
 
       ./node_modules/.bin/electron-builder \
           --dir \
-          --config scripts/build.mjs \
+          --config .electron-builder.config.mjs \
           -c.electronDist=electron-dist \
           -c.electronVersion=${electron.version}
 
