From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/87] haskell.packages.ghc912.doctest: correctly skip cabal-install tests
Date: Thu, 10 Jul 2025 21:35:15 +0000
Message-ID: <424162.patch.957606ce4f3b@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162/commits/957606ce4f3bd6f46454c5bd553f4ba375ff04bf
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.12.x.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index f8ebfb2b06e6..63162d068237 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -78,7 +78,7 @@ with haskellLib;
   tagged = doDistribute self.tagged_0_8_9;
   time-compat = doDistribute self.time-compat_1_9_8;
   extensions = doDistribute self.extensions_0_1_0_3;
-  doctest = doDistribute self.doctest_0_24_2;
+  doctest = doDistribute self.doctest_0_24_2; # see :/doctest_0_24_2 =/ below
   ghc-syntax-highlighter = doDistribute self.ghc-syntax-highlighter_0_0_13_0;
   ghc-lib = doDistribute self.ghc-lib_9_12_2_20250421;
   ghc-exactprint = doDistribute self.ghc-exactprint_1_12_0_0;
@@ -128,14 +128,14 @@ with haskellLib;
 
   relude = dontCheck super.relude;
 
-  doctest_0_24_0 = overrideCabal (drv: {
+  doctest_0_24_2 = overrideCabal (drv: {
     testFlags = drv.testFlags or [ ] ++ [
       # These tests require cabal-install (would cause infinite recursion)
       "--skip=/Cabal.Options"
       "--skip=/Cabal.Paths/paths"
       "--skip=/Cabal.ReplOptions" # >= 0.23
     ];
-  }) super.doctest_0_24_0;
+  }) super.doctest_0_24_2;
 
   # https://gitlab.haskell.org/ghc/ghc/-/issues/25930
   generic-lens = dontCheck super.generic-lens;
