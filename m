From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.*: NCG is no longer available on sparc for >= 9.4
Date: Tue, 24 Dec 2024 18:00:22 +0000
Message-ID: <367975.patch.45ab7eb93beb@nixpkgs.nixlore.dev>
In-Reply-To: <367975@nixpkgs.nixlore.dev>
References: <367975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367975/commits/45ab7eb93beb0d9a9803ef3f4d2f9e5c6befb0c5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://downloads.haskell.org/~ghc/9.4.1/docs/users_guide/9.4.1-notes.html
---
 pkgs/development/compilers/ghc/common-hadrian.nix            | 1 -
 pkgs/development/compilers/ghc/common-make-native-bignum.nix | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 3ea73b14653a..1bf79f29bf65 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -41,7 +41,6 @@
 
 , useLLVM ? !(stdenv.targetPlatform.isx86
               || stdenv.targetPlatform.isPower
-              || stdenv.targetPlatform.isSparc
               || stdenv.targetPlatform.isAarch64
               || stdenv.targetPlatform.isGhcjs
               || (lib.versionAtLeast version "9.12" && stdenv.targetPlatform.isRiscV64))
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index d4cb0f706572..7420164e93a0 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -38,7 +38,7 @@
     !(
       stdenv.targetPlatform.isx86
       || stdenv.targetPlatform.isPower
-      || stdenv.targetPlatform.isSparc
+      || (lib.versionOlder version "9.4" && stdenv.targetPlatform.isSparc)
       || (lib.versionAtLeast version "9.2" && stdenv.targetPlatform.isAarch64)
     ),
   # LLVM is conceptually a run-time-only dependency, but for
