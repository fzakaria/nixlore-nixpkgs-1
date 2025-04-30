From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages_20.mlir: unmark as broken
Date: Wed, 30 Apr 2025 02:29:15 +0000
Message-ID: <402959.patch.53aad6fa0ed8@nixpkgs.nixlore.dev>
In-Reply-To: <402959@nixpkgs.nixlore.dev>
References: <402959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402959/commits/53aad6fa0ed8e405d96efa03ae8949ae00c18a4e
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: #402482

mlir was originally broken when we got LLVM 20.1.1. Some time after it,
mlir is working but did not get marked as working.
---
 pkgs/development/compilers/llvm/common/mlir/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/mlir/default.nix b/pkgs/development/compilers/llvm/common/mlir/default.nix
index 40733ac29bb5..fc3c7cb9116b 100644
--- a/pkgs/development/compilers/llvm/common/mlir/default.nix
+++ b/pkgs/development/compilers/llvm/common/mlir/default.nix
@@ -88,8 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = llvm_meta // {
-    # Very broken since the dependencies aren't propagating at all with tblgen through the CMake.
-    broken = lib.versionAtLeast release_version "20";
     homepage = "https://mlir.llvm.org/";
     description = "Multi-Level IR Compiler Framework";
     longDescription = ''
