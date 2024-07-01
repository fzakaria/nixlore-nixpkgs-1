From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] toml11: set strictDeps as true
Date: Mon, 01 Jul 2024 23:15:29 +0000
Message-ID: <323899.patch.127cdbc477d9@nixpkgs.nixlore.dev>
In-Reply-To: <323899@nixpkgs.nixlore.dev>
References: <323899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323899/commits/127cdbc477d9b31328106d086ab0688789bc5f8d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toml11/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/to/toml11/package.nix b/pkgs/by-name/to/toml11/package.nix
index 2747dd4ee399..66d041807966 100644
--- a/pkgs/by-name/to/toml11/package.nix
+++ b/pkgs/by-name/to/toml11/package.nix
@@ -1,7 +1,8 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  stdenv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,7 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
-  meta = with lib; {
+  strictDeps = true;
+
+  meta = {
     homepage = "https://github.com/ToruNiina/toml11";
     description = "TOML for Modern C++";
     longDescription = ''
@@ -39,9 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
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
