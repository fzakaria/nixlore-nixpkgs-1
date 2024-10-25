From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/40] top-level/release-haskell.nix: remove ineffectual Cabal-syntax jobs
Date: Fri, 25 Oct 2024 12:12:38 +0000
Message-ID: <351154.patch.a721517d5e05@nixpkgs.nixlore.dev>
In-Reply-To: <351154@nixpkgs.nixlore.dev>
References: <351154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351154/commits/a721517d5e05f0ea87ea1b71eb31269158584867
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These jobs weren't actually generated since we don't add doDistribute to
Cabal-syntax*. It doesn't really matter since the Cabal job always
causes the corresponding Cabal-syntax to be built.
---
 pkgs/top-level/release-haskell.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 3842a8e1b128..d3b8ce555398 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -561,9 +561,7 @@ let
         compilerNames.ghc9101
       ] released;
       Cabal_3_10_3_0 = released;
-      Cabal-syntax_3_10_3_0 = released;
       Cabal_3_12_1_0 = released;
-      Cabal-syntax_3_12_1_0 = released;
       cabal2nix = lib.subtractLists [
         compilerNames.ghc9101
       ] released;
