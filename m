From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/48] Configure GHC 9.8 to use latest formatters
Date: Tue, 12 Dec 2023 04:42:23 +0000
Message-ID: <273710.patch.0c25d5bf9463@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/0c25d5bf9463fd57746e7df38d479dcda1c2efc2
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 76e0b8507f2c..d4eea01ccd0b 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -50,6 +50,7 @@ self: super: {
   xhtml = null;
 
   alex = super.alex_3_4_0_1;
+  fourmolu = super.fourmolu_0_14_1_0;
   free = super.free_5_2;
   # ghc-lib 9.8.1.20231121 required for Cabal to build: https://github.com/digital-asset/ghc-lib/issues/495
   ghc-lib = super.ghc-lib_9_8_1_20231121;
@@ -60,6 +61,7 @@ self: super: {
   hspec-discover = super.hspec-discover_2_11_7;
   hspec-hedgehog = super.hspec-hedgehog_0_1_1_0;
   hspec-meta = super.hspec-meta_2_11_7;
+  ormolu = super.ormolu_0_7_3_0;
   some = super.some_1_0_6;
   tagged = super.tagged_0_8_8;
   th-abstraction = super.th-abstraction_0_6_0_0;
@@ -78,6 +80,8 @@ self: super: {
 
   hpc-coveralls = doJailbreak super.hpc-coveralls; # https://github.com/guillaume-nargeot/hpc-coveralls/issues/82
 
+  newtype-generics = doJailbreak super.newtype-generics; # base >=4.9 && <4.19
+
   wl-pprint-extras = doJailbreak super.wl-pprint-extras; # containers >=0.4 && <0.6 is too tight; https://github.com/ekmett/wl-pprint-extras/issues/17
 
   # Test suite does not compile.
