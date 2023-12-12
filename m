From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/48] Can't believe I missed `ghc-lib-parser-ex` (GHC 9.8)
Date: Tue, 12 Dec 2023 04:42:43 +0000
Message-ID: <273710.patch.4ce085395f6e@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/4ce085395f6e3570bc4a91507bbd45f8a317b82b
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index a6089ef46263..780f4adc1620 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -58,6 +58,7 @@ self: super: {
   # ghc-lib 9.8.1.20231121 required for Cabal to build: https://github.com/digital-asset/ghc-lib/issues/495
   ghc-lib = super.ghc-lib_9_8_1_20231121;
   ghc-lib-parser = super.ghc-lib-parser_9_8_1_20231121;
+  ghc-lib-parser-ex = ghc-lib-parser-ex_9_8_0_0;
   github = super.github_0_29;
   hedgehog = super.hedgehog_1_4;
   hspec = super.hspec_2_11_7;
@@ -76,7 +77,7 @@ self: super: {
   tasty-hspec = super.tasty-hspec_1_2_0_4;
   th-abstraction = super.th-abstraction_0_6_0_0;
 
-  cabal-fmt = 
+  cabal-fmt =
     if pkgs.stdenv.targetPlatform.isDarwin && pkgs.stdenv.targetPlatform.isAarch64 then 
       overrideCabal (drv: {
         enableSeparateBinOutput = false;
