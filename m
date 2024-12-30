From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/47] haskell.packages.ghc9121: don't test pkgs that don't support 9.12
Date: Mon, 30 Dec 2024 12:10:56 +0000
Message-ID: <369373.patch.3c6c9898744d@nixpkgs.nixlore.dev>
In-Reply-To: <369373@nixpkgs.nixlore.dev>
References: <369373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369373/commits/3c6c9898744da7aa3f14c19246e724a0b6c892c0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hlint, ghc-tags and weeder are very much tied to the GHC version or an
appropriate version of ghc-lib and friends, but don't have a release
that supports it yet:

https://github.com/ndmitchell/hlint/issues/1628
https://github.com/ndmitchell/hlint/issues/1613
---
 pkgs/top-level/release-haskell.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index b44e3ed8ecc6..15546b3288bc 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -576,6 +576,7 @@ let
       hlint = lib.subtractLists [
         compilerNames.ghc902
         compilerNames.ghc9101
+        compilerNames.ghc9121
       ] released;
       hpack = released;
       hsdns = released;
@@ -600,11 +601,13 @@ let
         compilerNames.ghc928
       ];
       ghc-tags = lib.subtractLists [
+        compilerNames.ghc9121
       ] released;
       hashable = released;
       primitive = released;
       weeder = lib.subtractLists [
         compilerNames.ghc9101
+        compilerNames.ghc9121
       ] released;
     })
     {
