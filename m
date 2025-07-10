From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/87] haskellPackages.persistent-test: drop obsolete overrides
Date: Thu, 10 Jul 2025 21:34:25 +0000
Message-ID: <424162.patch.fb745cd5c470@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162/commits/fb745cd5c470015d6646839d0660ef37b441db43
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream Hackage and Stackage LTS have corrected the faulty bounds.
---
 .../haskell-modules/configuration-common.nix           | 10 ----------
 .../configuration-hackage2nix/main.yaml                |  1 -
 2 files changed, 11 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 20d3d3cc0d40..68cdd5f12fc2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1660,16 +1660,6 @@ with haskellLib;
       # https://github.com/NixOS/nixpkgs/issues/198495
       (dontCheckIf (pkgs.postgresqlTestHook.meta.broken) super.persistent-postgresql);
 
-  # Downgrade persistent-test to a version that's compatible with
-  # persistent < 2.16 (which Stackage prescribed).  Unfortunately, the
-  # bad version of persistent-test slipped into Stackage LTS because
-  # PVP allows it and LTS doesn't continuously run test suites (contrary
-  # to nightly).
-  # See also https://github.com/yesodweb/persistent/pull/1584#issuecomment-2939756529
-  #          https://github.com/commercialhaskell/stackage/issues/7768
-  persistent-test_2_13_1_4 = dontDistribute super.persistent-test;
-  persistent-test = doDistribute self.persistent-test_2_13_1_3;
-
   # Needs matching lsp-types
   # Allow lens >= 5.3
   lsp_2_4_0_0 = doDistribute (
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 11b6d196b68c..15bf59c518c3 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -109,7 +109,6 @@ extra-packages:
   - ormolu == 0.5.2.0                   # 2023-08-08: preserve for ghc 9.0
   - ormolu == 0.7.2.0                   # 2023-11-13: for ghc-lib-parser 9.6 compat
   - ormolu == 0.7.7.0                   # 2025-01-27: for ghc 9.10 compat
-  - persistent-test < 2.13.1.4          # 2025-06-04: incompatible with persistent < 2.16, see conf*-common.nix
   - postgresql-binary < 0.14            # 2025-01-19: Needed for building postgrest
   - primitive-unlifted == 0.1.3.1       # 2024-03-16: preserve for ghc 9.2
   - retrie < 1.2.0.0                    # 2022-12-30: preserve for ghc < 9.2
