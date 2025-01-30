From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] haskell.compiler: drop unnecessary `bb` binding
Date: Thu, 30 Jan 2025 17:06:14 +0000
Message-ID: <378063.patch.f2f4efd0331e@nixpkgs.nixlore.dev>
In-Reply-To: <378063@nixpkgs.nixlore.dev>
References: <378063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378063/commits/f2f4efd0331e18c930cab5cd11b9f3d6cc57b886
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 32506054c5e4..7e58224a93f2 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -148,11 +148,13 @@ let
       # that stage1's host platform is the same as stage0: build. Consequently,
       # stage0 needs to be build->build.
       #
-      # Note that we use bb.haskell.packages.*. haskell.packages.*.ghc is similar to
-      # stdenv: The ghc comes from the previous package set, i.e. this predicate holds:
-      # `name: pkgs: pkgs.haskell.packages.${name}.ghc == pkgs.buildPackages.haskell.compiler.${name}.ghc`.
-      # This isn't problematic since pkgsBuildBuild.buildPackages is also build->build,
-      # just something to keep in mind.
+      # Note that we use pkgsBuildBuild.haskell.packages.*.
+      # haskell.packages.*.ghc is similar to stdenv: The ghc comes from the
+      # previous package set, i.e. this predicate holds: `name: pkgs:
+      # pkgs.haskell.packages.${name}.ghc ==
+      # pkgs.buildPackages.haskell.compiler.${name}.ghc`. This isn't problematic
+      # since pkgsBuildBuild.buildPackages is also build->build, just something
+      # to keep in mind.
       bootPkgs = pkgsBuildBuild.haskell.packages.${bootPkgsAttr};
       llvmPackages = pkgs."llvmPackages_${toString llvmVersion}";
       buildTargetLlvmPackages = pkgsBuildTarget."llvmPackages_${toString llvmVersion}";
@@ -328,8 +330,6 @@ in
 
   compiler =
     let
-      # See Note [GHC boot pkgsBuildBuild]
-      bb = pkgsBuildBuild.haskell;
     in
     {
       # The integer-simple attribute set contains all the GHC compilers
@@ -372,7 +372,8 @@ in
       };
       ghcjs = compiler.ghcjs810;
       ghcjs810 = callPackage ../development/compilers/ghcjs/8.10 {
-        bootPkgs = bb.packages.ghc810;
+        # See Note [GHC boot pkgsBuildBuild]
+        bootPkgs = pkgsBuildBuild.haskell.packages.ghc810;
         ghcjsSrcJson = ../development/compilers/ghcjs/8.10/git.json;
         stage0 = ../development/compilers/ghcjs/8.10/stage0.nix;
       };
