From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/72] llvmPackages17.libcxx: fix FreeBSD vis a vis static compilation
Date: Sun, 17 Mar 2024 07:48:23 +0000
Message-ID: <296581.patch.4458c0965e08@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/4458c0965e08f53b34c9ad1077af8c629901a32e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/17/libcxx/default.nix | 3 +--
 pkgs/stdenv/freebsd/bootstrap-files/static.nix        | 2 +-
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/17/libcxx/default.nix b/pkgs/development/compilers/llvm/17/libcxx/default.nix
index 29c5dc696bf4..e510e4c3e332 100644
--- a/pkgs/development/compilers/llvm/17/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/17/libcxx/default.nix
@@ -1,8 +1,7 @@
 { lib, stdenv, llvm_meta
 , monorepoSrc, runCommand, fetchpatch
 , cmake, lndir, ninja, python3, fixDarwinDylibNames, version
-, cxxabi ? if stdenv.hostPlatform.isFreeBSD then libcxxrt else null
-, libcxxrt, libunwind
+, libunwind , cxxabi ? null
 , enableShared ? !stdenv.hostPlatform.isStatic
 }:
 
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/static.nix b/pkgs/stdenv/freebsd/bootstrap-files/static.nix
index ce9378d48ce2..982158df49bb 100644
--- a/pkgs/stdenv/freebsd/bootstrap-files/static.nix
+++ b/pkgs/stdenv/freebsd/bootstrap-files/static.nix
@@ -7,7 +7,7 @@ let
 in
   {
     bash = mkStatic pkgs.bash;
-    patchelf = mkStatic pkgs.patchelf;
+    patchelf = (mkStatic pkgs.patchelf).overrideAttrs { NIX_LDFLAGS = "-lc++abi"; };
     gnutar = (mkStatic pkgs.gnutar).override { libintl = pkgs.gettext.override { enableStatic = true; }; };
     xz = mkStatic pkgs.xz;
     coreutils = (mkStatic pkgs.coreutils).override { gmpSupport = false; libiconv = pkgs.libiconvReal.override { enableStatic = true; }; };
