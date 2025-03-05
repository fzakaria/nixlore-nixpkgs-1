From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.libunwind: move patches out of common
Date: Wed, 05 Mar 2025 05:20:58 +0000
Message-ID: <387180.patch.92d206e17a91@nixpkgs.nixlore.dev>
In-Reply-To: <387180@nixpkgs.nixlore.dev>
References: <387180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387180/commits/92d206e17a91ae43e4deb16b58f1bdbd44a45c9a
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/default.nix          | 3 ---
 .../development/compilers/llvm/common/libunwind/default.nix | 6 +++++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 06a38b45064e..218d1a84055c 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -1191,9 +1191,6 @@ let
         );
 
         libunwind = callPackage ./libunwind {
-          patches = lib.optional (lib.versionOlder metadata.release_version "17") (
-            metadata.getVersionFile "libunwind/gnu-install-dirs.patch"
-          );
           stdenv = overrideCC stdenv buildLlvmTools.clangWithLibcAndBasicRt;
         };
 
diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index 4891878c6a99..e912092353e1 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , release_version
-, patches ? []
 , src ? null
 , llvm_meta
 , version
@@ -13,6 +12,7 @@
 , libcxx
 , enableShared ? !stdenv.hostPlatform.isStatic
 , devExtraCmakeFlags ? []
+, getVersionFile
 }:
 let
   pname = "libunwind";
@@ -33,6 +33,10 @@ let
       cp -r ${monorepoSrc}/runtimes "$out"
     '') else src;
 
+  patches = lib.optional (lib.versionOlder release_version "17") (
+    getVersionFile "libunwind/gnu-install-dirs.patch"
+  );
+
   hasPatches = builtins.length patches > 0;
 
   prePatch = lib.optionalString (lib.versionAtLeast release_version "15" && (hasPatches || lib.versionOlder release_version "18")) ''
