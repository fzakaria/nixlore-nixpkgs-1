From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/48] Jailbreak `hw-fingertree`, `hw-fingertree-strict`, and `hw-prim` for GHC 9.8
Date: Tue, 12 Dec 2023 04:42:29 +0000
Message-ID: <273710.patch.6f3c90335d59@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/6f3c90335d597d8ffa5f2dc8c11b1ddd8f44d48c
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-ghc-9.8.x.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 38284be543a9..9a8f7ef05b9f 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -51,9 +51,9 @@ self: super: {
 
   alex = super.alex_3_4_0_1;
   bifunctors = super.bifunctors_5_6_1;
+  doctest = super.doctest_0_22_2;
   fourmolu = super.fourmolu_0_14_1_0;
   free = super.free_5_2;
-  doctest = super.doctest_0_22_2;
   # ghc-lib 9.8.1.20231121 required for Cabal to build: https://github.com/digital-asset/ghc-lib/issues/495
   ghc-lib = super.ghc-lib_9_8_1_20231121;
   ghc-lib-parser = super.ghc-lib-parser_9_8_1_20231121;
@@ -85,6 +85,10 @@ self: super: {
 
   hpc-coveralls = doJailbreak super.hpc-coveralls; # https://github.com/guillaume-nargeot/hpc-coveralls/issues/82
 
+  hw-fingertree = doJailbreak super.hw-fingertree; # deepseq >=1.4 && <1.5
+  hw-fingertree-strict = doJailbreak super.hw-fingertree-strict; # deepseq >=1.4 && <1.5
+  hw-prim = doJailbreak super.hw-prim; # ghc-prim >=0.5 && <0.11
+
   newtype-generics = doJailbreak super.newtype-generics; # base >=4.9 && <4.19
 
   wl-pprint-extras = doJailbreak super.wl-pprint-extras; # containers >=0.4 && <0.6 is too tight; https://github.com/ekmett/wl-pprint-extras/issues/17
