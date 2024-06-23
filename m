From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] haskellPackages.cabal-gild: Fix build by dropping obsolete overrides
Date: Sun, 23 Jun 2024 11:49:37 +0000
Message-ID: <321948.patch.4a8fbb53f249@nixpkgs.nixlore.dev>
In-Reply-To: <321948@nixpkgs.nixlore.dev>
References: <321948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321948/commits/4a8fbb53f249dbc5c99901388d20be19e61b0bd9
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 98c0e7119adc..4a3b92cf3b19 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3074,11 +3074,6 @@ self: super: {
   # https://github.com/isovector/cornelis/issues/150
   cornelis = dontCheck super.cornelis;
 
-  cabal-gild = super.cabal-gild.overrideScope (self: super: {
-    tasty = super.tasty_1_5_1;
-    tasty-quickcheck = super.tasty-quickcheck_0_11;
-  });
-
   lzma = doJailbreak (super.lzma.overrideScope (self: super: {
     tasty = super.tasty_1_5_1;
   }));
