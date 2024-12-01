From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] various: remove unused substituteAll imports
Date: Sun, 01 Dec 2024 13:49:16 +0000
Message-ID: <360770.patch.217d3132cfaf@nixpkgs.nixlore.dev>
In-Reply-To: <360770@nixpkgs.nixlore.dev>
References: <360770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360770/commits/217d3132cfaf728be0b0728d7ecf2c05dd0791ff
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix                     | 1 -
 pkgs/build-support/dotnet/build-dotnet-module/default.nix | 1 -
 pkgs/by-name/cb/cbmc/package.nix                          | 1 -
 pkgs/by-name/tp/tpm2-pkcs11/package.nix                   | 2 +-
 pkgs/development/compilers/llvm/common/clang/default.nix  | 1 -
 pkgs/development/tools/electron/common.nix                | 1 -
 6 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 80c5c79dea91..c948d802a953 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -26,7 +26,6 @@
 , skopeo
 , stdenv
 , storeDir ? builtins.storeDir
-, substituteAll
 , symlinkJoin
 , tarsum
 , util-linux
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 7b02b92b3c65..418e21b36c70 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -3,7 +3,6 @@
   runtimeShell,
   stdenvNoCC,
   callPackage,
-  substituteAll,
   writeShellScript,
   makeWrapper,
   dotnetCorePackages,
diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
index fb360095c7bc..afec7c8aca05 100644
--- a/pkgs/by-name/cb/cbmc/package.nix
+++ b/pkgs/by-name/cb/cbmc/package.nix
@@ -11,7 +11,6 @@
   makeWrapper,
   perl,
   substituteAll,
-  substitute,
   cudd,
   fetchurl,
   nix-update-script,
diff --git a/pkgs/by-name/tp/tpm2-pkcs11/package.nix b/pkgs/by-name/tp/tpm2-pkcs11/package.nix
index 80d9a1c45200..06ae9c5f849c 100644
--- a/pkgs/by-name/tp/tpm2-pkcs11/package.nix
+++ b/pkgs/by-name/tp/tpm2-pkcs11/package.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, substituteAll
+{ stdenv, lib, fetchFromGitHub
 , pkg-config, autoreconfHook, autoconf-archive, makeWrapper, patchelf
 , tpm2-tss, tpm2-tools, opensc, openssl, sqlite, python3, glibc, libyaml
 , abrmdSupport ? true, tpm2-abrmd ? null
diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 88f5dfd84d6a..e1d052e0ab7b 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -5,7 +5,6 @@
 , src ? null
 , monorepoSrc ? null
 , runCommand
-, substituteAll
 , cmake
 , ninja
 , libxml2
diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index bd4843edbcca..3be25cfbe9d0 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -8,7 +8,6 @@
 , fixup-yarn-lock
 , npmHooks
 , yarn
-, substituteAll
 , libnotify
 , unzip
 , pkgs
