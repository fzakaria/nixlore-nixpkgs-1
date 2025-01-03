From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] lrcget: 0.5.0 -> 0.9.0
Date: Fri, 03 Jan 2025 13:50:01 +0000
Message-ID: <370606.patch.59afc7e31d4d@nixpkgs.nixlore.dev>
In-Reply-To: <370606@nixpkgs.nixlore.dev>
References: <370606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370606/commits/59afc7e31d4d740574f831cafca797651930a65a
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tranxuanthang/lrcget/compare/refs/tags/0.5.0...0.9.0

Changelog: https://github.com/tranxuanthang/lrcget/releases/tag/0.9.0
(cherry picked from commit a33f200bfcdd59f9939a549b11d6b555d50bc819)
---
 pkgs/by-name/lr/lrcget/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
index 8b293a59ddc5..fa71bb3e0de0 100644
--- a/pkgs/by-name/lr/lrcget/package.nix
+++ b/pkgs/by-name/lr/lrcget/package.nix
@@ -2,7 +2,7 @@
   dbus,
   openssl,
   gtk3,
-  webkitgtk_4_0,
+  webkitgtk_4_1,
   pkg-config,
   wrapGAppsHook3,
   fetchFromGitHub,
@@ -17,18 +17,18 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "lrcget";
-  version = "0.5.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "tranxuanthang";
     repo = "lrcget";
     rev = "${version}";
-    hash = "sha256-phsiVscbgQwMVWwVizb1n/6OlftQYWvkJ5+As5ITFrQ=";
+    hash = "sha256-XaQV3YwG15VLcgFJLGsRxCz4n50vAIYxXk09c0GKn5g=";
   };
 
   sourceRoot = "${src.name}/src-tauri";
 
-  cargoHash = "sha256-mHti3KLjKe25qPLFf0ofzcM2wU4nvhiusIC4bpUdtiY=";
+  cargoHash = "sha256-l8HMkMMXiYlmaZx+tHE0CXZa2bZakSO/uvJ1lq44Ybk=";
 
   frontend = buildNpmPackage {
     inherit version src;
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage rec {
     # To fix `npm ERR! Your cache folder contains root-owned files`
     makeCacheWritable = true;
 
-    npmDepsHash = "sha256-vjDj3b7GVZvM9ioVBp5JpRbWUa33EK6qFTDVgCZkGRA=";
+    npmDepsHash = "sha256-N48+C3NNPYg/rOpnRNmkZfZU/ZHp8imrG/tiDaMGsCE=";
 
     postBuild = ''
       cp -r dist/ $out
@@ -53,7 +53,8 @@ rustPlatform.buildRustPackage rec {
   postPatch = ''
     cp -r $frontend ./frontend
 
-    substituteInPlace tauri.conf.json --replace-fail '"distDir": "../dist"' '"distDir": "./frontend"'
+    substituteInPlace tauri.conf.json \
+      --replace-fail '"frontendDist": "../dist"' '"frontendDist": "./frontend"'
   '';
 
   nativeBuildInputs = [
@@ -70,7 +71,7 @@ rustPlatform.buildRustPackage rec {
       gtk3
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      webkitgtk_4_0
+      webkitgtk_4_1
       alsa-lib
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
