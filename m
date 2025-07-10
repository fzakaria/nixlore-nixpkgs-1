From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/87] haskellPackages.cabal2nix-unstable: build against Cabal 3.14
Date: Thu, 10 Jul 2025 21:34:15 +0000
Message-ID: <424162.patch.1c393bb828b5@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162/commits/1c393bb828b5616a0533423145174379106dee18
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages in Hackage apparently now declare cabal-version: 3.12, so
let's bump cabal2nix-unstable to the latest Cabal version we ship. We
should probably do this for pkgs.cabal2nix as well, but I'm not sure how
to it exactly.
---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c8bb9c200ade..51093e745d91 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -104,6 +104,9 @@ with haskellLib;
         cabalInstallOverlay = cself: csuper: {
           Cabal = cself.Cabal_3_14_2_0;
           Cabal-syntax = cself.Cabal-syntax_3_14_2_0;
+
+          # Only needed for cabal2nix, hpack < 0.37 forbids Cabal >= 3.14
+          hpack = cself.hpack_0_38_1;
         };
       in
       {
@@ -169,11 +172,14 @@ with haskellLib;
           # May as well…
           (self.generateOptparseApplicativeCompletions [ "guardian" ])
         ];
+
+        cabal2nix-unstable = super.cabal2nix-unstable.overrideScope cabalInstallOverlay;
       }
     )
     cabal-install
     cabal-install-solver
     guardian
+    cabal2nix-unstable
     ;
 
   # Expected test output for these accidentally checks the absolute location of the source directory
