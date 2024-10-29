From: "Duncan Steele" <steeleduncan@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] objfw: use clang stdenv
Date: Tue, 29 Oct 2024 07:54:37 +0000
Message-ID: <352049.patch.0c5f2e03731f@nixpkgs.nixlore.dev>
In-Reply-To: <352049@nixpkgs.nixlore.dev>
References: <352049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352049/commits/0c5f2e03731f61f76e9ca528c50bff1bea4240ea
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/objfw/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
index 976c2c3990c4..4a02e4989849 100644
--- a/pkgs/by-name/ob/objfw/package.nix
+++ b/pkgs/by-name/ob/objfw/package.nix
@@ -2,13 +2,12 @@
   autoconf,
   autogen,
   automake,
-  clang,
+  clangStdenv,
   fetchFromGitHub,
   lib,
-  stdenv,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+clangStdenv.mkDerivation (finalAttrs: {
   pname = "objfw";
   version = "1.1.7";
 
@@ -20,7 +19,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    clang
     automake
     autogen
     autoconf
