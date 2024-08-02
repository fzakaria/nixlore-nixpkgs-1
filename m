From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] toml11: rework
Date: Fri, 02 Aug 2024 01:32:29 +0000
Message-ID: <331649.patch.bc2063600751@nixpkgs.nixlore.dev>
In-Reply-To: <331649@nixpkgs.nixlore.dev>
References: <331649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331649/commits/bc2063600751e6693fe0f7e29bd67db0973c811b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- ninja
- strictDeps
- add updateScript
---
 pkgs/by-name/to/toml11/package.nix | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/to/toml11/package.nix b/pkgs/by-name/to/toml11/package.nix
index 2747dd4ee399..2a2b6d79b54f 100644
--- a/pkgs/by-name/to/toml11/package.nix
+++ b/pkgs/by-name/to/toml11/package.nix
@@ -1,7 +1,10 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  gitUpdater,
+  ninja,
+  stdenv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,9 +20,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    ninja
   ];
 
-  meta = with lib; {
+  strictDeps = true;
+
+  passthru = {
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+    };
+  };
+
+  meta = {
     homepage = "https://github.com/ToruNiina/toml11";
     description = "TOML for Modern C++";
     longDescription = ''
@@ -39,9 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
       - It correctly handles UTF-8 sequences, with or without BOM, both on posix
         and Windows.
     '';
-    license = licenses.mit;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.unix ++ platforms.windows;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = with lib.platforms; unix ++ windows;
   };
 })
 # TODO [ AndersonTorres ]: tests
