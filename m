From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.*.semaphore-compat: only test on GHC == 9.6.*
Date: Thu, 06 Feb 2025 13:39:34 +0000
Message-ID: <379837.patch.693cc5ffe409@nixpkgs.nixlore.dev>
In-Reply-To: <379837@nixpkgs.nixlore.dev>
References: <379837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379837/commits/693cc5ffe409800801d9214f1a97e0bdba325c43
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

semaphore-compat only supports unix >= 2.8.1.0 which is bundled with
GHC >= 9.6. Packages for GHC < 9.6 that depend on semaphore-compat will
need to overrideScope unix, probably. My current hope is that we can
just avoid this whole issue or such packages only conditionally need
semaphore-compat for ghc >= 9.6.
---
 pkgs/top-level/release-haskell.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 4c44d6624fd3..3a6be7d93fe3 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -604,12 +604,8 @@ let
       hashable = released;
       primitive = released;
       semaphore-compat = [
-        # Compiler < 9.8 don't have the semaphore-compat core package
-        compilerNames.ghc865Binary
-        compilerNames.ghc8107
-        compilerNames.ghc902
-        compilerNames.ghc928
-        compilerNames.ghc948
+        # Compiler < 9.8 don't have the semaphore-compat core package, but
+        # requires unix >= 2.8.1.0 which implies GHC >= 9.6 for us.
         compilerNames.ghc966
       ];
       weeder = lib.subtractLists [
