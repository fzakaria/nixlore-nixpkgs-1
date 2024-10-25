From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/40] haskell.compiler.ghcHEAD: 9.11.20240423 -> 9.13.20241031
Date: Fri, 25 Oct 2024 12:12:40 +0000
Message-ID: <351154.patch.c409770da864@nixpkgs.nixlore.dev>
In-Reply-To: <351154@nixpkgs.nixlore.dev>
References: <351154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351154/commits/c409770da864bb27b263845e2740aea753444651
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, it won't be possible to build 9.12 nor, in all
likelihood, 9.14 with Cabal 3.12 or 3.14 (which are shipped with GHC 9.8
and 9.10, respectively) due to
<https://gitlab.haskell.org/ghc/ghc/-/commit/145a6477854d4003a07573d5e7ffa0c9a64ae29c>.
Since this has been confirmed by upstream, we'll have to bite the bullet
and adjust our hadrian bootstrapping logic to deal with that.
Fortunately, we at least have gotten a hackage released version of Cabal
3.14, so we don't need to bootstrap from an in tree Cabal version.
---
 pkgs/development/compilers/ghc/head.nix                 | 6 +++---
 pkgs/development/tools/haskell/hadrian/make-hadrian.nix | 3 +++
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index 8830b8d179b2..10554c4cb48a 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -1,5 +1,5 @@
 import ./common-hadrian.nix {
-  version = "9.11.20240423";
-  rev = "dddc9dff0547733a10e7f505612ab9df3a7c21b6";
-  sha256 = "0993sdmzzyymllck8mcpa1zgrjqjfxcvk1ykvfc18bvbs4145cm9";
+  version = "9.13.20241031";
+  rev = "0b11cdc022ce33d089db95b2b2e7c1f4bb326d37";
+  sha256 = "0kqnpcgv49ricbr950lffs8gx7jrcg6anzc0qvwy5pb518w0d37i";
 }
diff --git a/pkgs/development/tools/haskell/hadrian/make-hadrian.nix b/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
index fb9ee89f7cdb..8db821a9794d 100644
--- a/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
+++ b/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
@@ -52,4 +52,7 @@ callPackage' ./hadrian.nix ({
   # to build hadrian. (Hackage-released conditional dependencies are handled
   # in ./hadrian.nix without requiring intervention here.)
   inherit ghc-platform ghc-toolchain;
+} // lib.optionalAttrs (lib.versionAtLeast ghcVersion "9.11") {
+  # See https://gitlab.haskell.org/ghc/ghc/-/commit/145a6477854d4003a07573d5e7ffa0c9a64ae29c
+  Cabal = bootPkgs.Cabal_3_14_0_0;
 })
