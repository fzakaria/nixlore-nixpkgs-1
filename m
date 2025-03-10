From: "oluceps" <secinia@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ecc-rs: fix wrapper
Date: Mon, 10 Mar 2025 16:59:03 +0000
Message-ID: <388749.patch.e07e69f2fcb7@nixpkgs.nixlore.dev>
In-Reply-To: <388749@nixpkgs.nixlore.dev>
References: <388749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388749/commits/e07e69f2fcb725dcde3f5acf5a3fa25b3c07235c
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nikitax44 <49244351+nikitax44@users.noreply.github.com>
---
 pkgs/by-name/ec/ecc/package.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ec/ecc/package.nix b/pkgs/by-name/ec/ecc/package.nix
index 147d3944581f..36a437b58720 100644
--- a/pkgs/by-name/ec/ecc/package.nix
+++ b/pkgs/by-name/ec/ecc/package.nix
@@ -6,6 +6,8 @@
   pkg-config,
   elfutils,
   zlib,
+  gnused,
+  bash,
 }:
 let
   inherit (rustPackages.rustc) llvmPackages;
@@ -112,15 +114,16 @@ rustPlatform.buildRustPackage rec {
 
   postFixup = ''
     wrapProgram $out/bin/ecc-rs \
-      --prefix LIBCLANG_PATH : ${lib.getLib llvmPackages.libclang}/lib \
-      --prefix PATH : ${
-        lib.makeBinPath (
-          with llvmPackages;
-          [
-            clang
-            bintools-unwrapped
-          ]
-        )
+      --unset NIX_HARDENING_ENABLE \
+      --set LIBCLANG_PATH ${lib.getLib llvmPackages.libclang}/lib \
+      --set-default EUNOMIA_HOME "\$HOME/.local/share/eunomia" \
+      --set PATH ${
+        lib.makeBinPath [
+          llvmPackages.clang
+          llvmPackages.bintools-unwrapped
+          gnused
+          bash
+        ]
       }
   '';
 
