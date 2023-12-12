From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/48] Configure more packages to use latest version for GHC 9.8.1
Date: Tue, 12 Dec 2023 04:42:25 +0000
Message-ID: <273710.patch.2d2b654b5df4@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/2d2b654b5df48564bac1063f6c408f12fd37112f
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.8.x.nix            | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index d4eea01ccd0b..bea6fd6c12e7 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -50,6 +50,7 @@ self: super: {
   xhtml = null;
 
   alex = super.alex_3_4_0_1;
+  bifunctors = super.bifunctors_5_6_1;
   fourmolu = super.fourmolu_0_14_1_0;
   free = super.free_5_2;
   # ghc-lib 9.8.1.20231121 required for Cabal to build: https://github.com/digital-asset/ghc-lib/issues/495
@@ -62,6 +63,8 @@ self: super: {
   hspec-hedgehog = super.hspec-hedgehog_0_1_1_0;
   hspec-meta = super.hspec-meta_2_11_7;
   ormolu = super.ormolu_0_7_3_0;
+  rebase = super.rebase_1_20_1_1;
+  semigroupoids = super.semigroupoids_6_0_0_1;
   some = super.some_1_0_6;
   tagged = super.tagged_0_8_8;
   th-abstraction = super.th-abstraction_0_6_0_0;
@@ -83,8 +86,4 @@ self: super: {
   newtype-generics = doJailbreak super.newtype-generics; # base >=4.9 && <4.19
 
   wl-pprint-extras = doJailbreak super.wl-pprint-extras; # containers >=0.4 && <0.6 is too tight; https://github.com/ekmett/wl-pprint-extras/issues/17
-
-  # Test suite does not compile.
-  persistent-sqlite = dontCheck super.persistent-sqlite;
-  system-fileio = dontCheck super.system-fileio;  # avoid dependency on broken "patience"
 }
