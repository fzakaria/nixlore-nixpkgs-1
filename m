From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/85] haskell.compiler.*: remove perl from buildInputs
Date: Tue, 03 Sep 2024 15:12:02 +0000
Message-ID: <339272.patch.4903ac938b7d@nixpkgs.nixlore.dev>
In-Reply-To: <339272@nixpkgs.nixlore.dev>
References: <339272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339272/commits/4903ac938b7d1c3dd1b40a0f8e97abcf904b30c3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perl is only needed in some situations as a build time dependency to run
build scripts. The final GHC doesn't require perl.
---
 pkgs/development/compilers/ghc/8.10.7.nix                    | 2 +-
 pkgs/development/compilers/ghc/common-hadrian.nix            | 2 +-
 pkgs/development/compilers/ghc/common-make-native-bignum.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
index 21e19837757b..1b6bb9ffa925 100644
--- a/pkgs/development/compilers/ghc/8.10.7.nix
+++ b/pkgs/development/compilers/ghc/8.10.7.nix
@@ -450,7 +450,7 @@ stdenv.mkDerivation (rec {
     bootPkgs.ghc
   ];
 
-  buildInputs = [ perl bash ] ++ (libDeps hostPlatform);
+  buildInputs = [ bash ] ++ (libDeps hostPlatform);
 
   depsTargetTarget = map lib.getDev (libDeps targetPlatform);
   depsTargetTargetPropagated = map (lib.getOutput "out") (libDeps targetPlatform);
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 1ef7c6352254..f97c355593cc 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -572,7 +572,7 @@ stdenv.mkDerivation ({
     bootPkgs.ghc
   ];
 
-  buildInputs = [ perl bash ] ++ (libDeps hostPlatform);
+  buildInputs = [ bash ] ++ (libDeps hostPlatform);
 
   depsTargetTarget = map lib.getDev (libDeps targetPlatform);
   depsTargetTargetPropagated = map (lib.getOutput "out") (libDeps targetPlatform);
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index 29c68c8373d2..d028d4535aec 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -468,7 +468,7 @@ stdenv.mkDerivation (rec {
     bootPkgs.ghc
   ];
 
-  buildInputs = [ perl bash ] ++ (libDeps hostPlatform);
+  buildInputs = [ bash ] ++ (libDeps hostPlatform);
 
   depsTargetTarget = map lib.getDev (libDeps targetPlatform);
   depsTargetTargetPropagated = map (lib.getOutput "out") (libDeps targetPlatform);
