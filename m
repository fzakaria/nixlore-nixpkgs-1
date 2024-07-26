From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/58] haskellPackages.cpython: remove python 3.11 pin
Date: Fri, 26 Jul 2024 09:32:32 +0000
Message-ID: <330127.patch.48fb94927e7d@nixpkgs.nixlore.dev>
In-Reply-To: <330127@nixpkgs.nixlore.dev>
References: <330127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330127/commits/48fb94927e7dc09205996c5a568b87ce277f1783
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the cpython 3.9.0 release, the breaking changes in the C-API for python's unicode are handeled correctly via an upstream fix, see https://github.com/zsedem/haskell-cpython/pull/22
---
 pkgs/development/haskell-modules/configuration-common.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a48be42dd0e1..df85d72467cc 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3111,11 +3111,4 @@ self: super: {
   # 2024-07-09: zinza has bumped their QuickCheck and tasty dependencies beyond stackage lts.
   # Can possibly be removed once QuickCheck >= 2.15 and tasty >= 1.5
   zinza = dontCheck super.zinza;
-
-  # Python 3.12 breaks unicode C-API. Requires an upstream fix in the CPython
-  # package to support Python > 3.12 API. Thus, should be removed at next CPython
-  # Hackage release.
-  cpython = super.cpython.override {
-    python3 = pkgs.python311;
-  };
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
