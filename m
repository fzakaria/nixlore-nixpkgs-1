From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] haskellPackages.Cabal_3_14_*: 3.14.1.0 -> 3.14.1.1
Date: Sun, 05 Jan 2025 17:20:10 +0000
Message-ID: <371195.patch.15f454e8ee95@nixpkgs.nixlore.dev>
In-Reply-To: <371195@nixpkgs.nixlore.dev>
References: <371195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371195/commits/15f454e8ee95b7d984dee3a826cfe3eba1203b5e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/haskell.section.md               | 2 +-
 pkgs/development/haskell-modules/configuration-common.nix | 6 +++---
 pkgs/development/tools/haskell/hadrian/make-hadrian.nix   | 2 +-
 pkgs/top-level/release-haskell.nix                        | 2 +-
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index 9ad32a3d20fb..75a23b6aee2f 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -764,7 +764,7 @@ that depend on that library, you may want to use:
 
 ```nix
 haskellPackages.haskell-ci.overrideScope (self: super: {
-  Cabal = self.Cabal_3_14_1_0;
+  Cabal = self.Cabal_3_14_1_1;
 })
 ```
 
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 35d86edb7297..3e0710ce5e67 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -29,14 +29,14 @@ self: super: {
   Cabal_3_12_1_0 = doDistribute (super.Cabal_3_12_1_0.override {
     Cabal-syntax = self.Cabal-syntax_3_12_1_0;
   });
-  Cabal_3_14_1_0 = doDistribute (super.Cabal_3_14_1_0.override {
+  Cabal_3_14_1_1 = doDistribute (super.Cabal_3_14_1_1.override {
     Cabal-syntax = self.Cabal-syntax_3_14_1_0;
   });
 
   # hackage-security == 0.6.2.6 has a wider support range in theory, but it only
   # makes sense to use the non Stackage version if we want to use Cabal* >= 3.14
   hackage-security_0_6_2_6 = super.hackage-security_0_6_2_6.override {
-    Cabal = self.Cabal_3_14_1_0;
+    Cabal = self.Cabal_3_14_1_1;
     Cabal-syntax = self.Cabal-syntax_3_14_1_0;
   };
 
@@ -49,7 +49,7 @@ self: super: {
         {
           hackage-security = self.hackage-security_0_6_2_6;
         } // lib.optionalAttrs (lib.versionOlder self.ghc.version "9.12") {
-          Cabal = cself.Cabal_3_14_1_0;
+          Cabal = cself.Cabal_3_14_1_1;
           Cabal-syntax = cself.Cabal-syntax_3_14_1_0;
         };
     in
diff --git a/pkgs/development/tools/haskell/hadrian/make-hadrian.nix b/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
index 242ca5c914f9..6e668e9a6914 100644
--- a/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
+++ b/pkgs/development/tools/haskell/hadrian/make-hadrian.nix
@@ -64,6 +64,6 @@ callPackage' ./hadrian.nix (
   }
   // lib.optionalAttrs (lib.versionAtLeast ghcVersion "9.11") {
     # See https://gitlab.haskell.org/ghc/ghc/-/commit/145a6477854d4003a07573d5e7ffa0c9a64ae29c
-    Cabal = bootPkgs.Cabal_3_14_1_0;
+    Cabal = bootPkgs.Cabal_3_14_1_1;
   }
 )
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 919e9061a518..9b32c403ca41 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -563,7 +563,7 @@ let
       ] released;
       Cabal_3_10_3_0 = released;
       Cabal_3_12_1_0 = released;
-      Cabal_3_14_1_0 = released;
+      Cabal_3_14_1_1 = released;
       cabal2nix = released;
       cabal2nix-unstable = released;
       funcmp = released;
