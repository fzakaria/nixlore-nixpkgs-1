From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apbs: fix build with gcc-14
Date: Wed, 15 Jan 2025 22:25:17 +0000
Message-ID: <374155.patch.fc04d4a3d389@nixpkgs.nixlore.dev>
In-Reply-To: <374155@nixpkgs.nixlore.dev>
References: <374155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374155/commits/fc04d4a3d389a4189910e55666a1c8e9957e8a02
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apbs/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apbs/package.nix b/pkgs/by-name/ap/apbs/package.nix
index 41a05f70f9fc..badb2e0b2d2c 100644
--- a/pkgs/by-name/ap/apbs/package.nix
+++ b/pkgs/by-name/ap/apbs/package.nix
@@ -33,8 +33,9 @@ let
       "-DBUILD_SUPERLU=OFF"
     ];
 
-    env = lib.optionalAttrs stdenv.cc.isClang {
-      NIX_CFLAGS_COMPILE = "-Wno-error=implicit-int";
+    env = {
+      # Required for gcc-14 and clang build
+      NIX_CFLAGS_COMPILE = "-Wno-error=implicit-int -Wno-error=incompatible-pointer-types";
     };
 
     buildInputs = [
@@ -99,6 +100,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = lib.optionalAttrs stdenv.cc.isClang {
     NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-function-pointer-types";
+  } // lib.optionalAttrs (stdenv.cc.isGNU) {
+    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
   };
 
   doCheck = true;
