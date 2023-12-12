From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/48] Try to fix cycle when building `cabal-fmt` on `aarch64-darwin`
Date: Tue, 12 Dec 2023 04:42:42 +0000
Message-ID: <273710.patch.6cad1990fd96@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/6cad1990fd96bb67453ad321afee15ea225c7b9b
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try to disable separate `bin` output
---
 .../haskell-modules/configuration-ghc-9.8.x.nix          | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 085d14e76ee0..a6089ef46263 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -51,6 +51,7 @@ self: super: {
 
   alex = super.alex_3_4_0_1;
   bifunctors = super.bifunctors_5_6_1;
+  cabal-install-solver = super.cabal-install-solver_3_10_2_1;
   doctest = super.doctest_0_22_2;
   fourmolu = super.fourmolu_0_14_1_0;
   free = super.free_5_2;
@@ -75,6 +76,14 @@ self: super: {
   tasty-hspec = super.tasty-hspec_1_2_0_4;
   th-abstraction = super.th-abstraction_0_6_0_0;
 
+  cabal-fmt = 
+    if pkgs.stdenv.targetPlatform.isDarwin && pkgs.stdenv.targetPlatform.isAarch64 then 
+      overrideCabal (drv: {
+        enableSeparateBinOutput = false;
+      }) (super.cabal-fmt)
+    else 
+      super.cabal-fmt;
+
   ChasingBottoms = dontCheck (doJailbreak super.ChasingBottoms); # base >=4.2 && <4.19
 
   # https://github.com/obsidiansystems/commutative-semigroups/issues/13
