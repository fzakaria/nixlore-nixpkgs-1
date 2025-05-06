From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ghc.bootstrapAvailable: init
Date: Tue, 06 May 2025 09:39:04 +0000
Message-ID: <404599.patch.a120e6098d2b@nixpkgs.nixlore.dev>
In-Reply-To: <404599@nixpkgs.nixlore.dev>
References: <404599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404599/commits/a120e6098d2b8aa06ac8bfe30a9511e585f930bc
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will give packages that e.g. want to optionally disable pandoc
based on availability a simple attribute to check, rather than having
to copy quite a complex conditional between packages.
---
 pkgs/development/compilers/ghc/8.10.7.nix                    | 2 ++
 pkgs/development/compilers/ghc/common-hadrian.nix            | 2 ++
 pkgs/development/compilers/ghc/common-make-native-bignum.nix | 2 ++
 3 files changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
index b794cf656b8a..c972f29289d3 100644
--- a/pkgs/development/compilers/ghc/8.10.7.nix
+++ b/pkgs/development/compilers/ghc/8.10.7.nix
@@ -640,6 +640,8 @@ stdenv.mkDerivation (
 
       # Our Cabal compiler name
       haskellCompilerName = "ghc-${version}";
+
+      bootstrapAvailable = lib.meta.availableOn stdenv.buildPlatform bootPkgs.ghc;
     };
 
     meta = {
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index a78b8a1a90da..b9c58450f261 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -838,6 +838,8 @@ stdenv.mkDerivation (
       # TODO(@sternenseemann): there's no stage0:exe:haddock target by default,
       # so haddock isn't available for GHC cross-compilers. Can we fix that?
       hasHaddock = stdenv.hostPlatform == stdenv.targetPlatform;
+
+      bootstrapAvailable = lib.meta.availableOn stdenv.buildPlatform bootPkgs.ghc;
     };
 
     meta = {
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index 3c236bb4c45d..03ad68c392a1 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -645,6 +645,8 @@ stdenv.mkDerivation (
 
       # Our Cabal compiler name
       haskellCompilerName = "ghc-${version}";
+
+      bootstrapAvailable = lib.meta.availableOn stdenv.buildPlatform bootPkgs.ghc;
     };
 
     meta = {
