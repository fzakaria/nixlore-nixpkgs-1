From: "Greg Pfeil" <greg@technomadic.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] haskellPackages.yaya-hedgehog: remove dependency override
Date: Sun, 05 Jan 2025 01:31:09 +0000
Message-ID: <371032.patch.299563c31d97@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/299563c31d97070fc1ee4654337f532129d874ba
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The yaya and yaya-hedgehog packages used to have a cyclic dependency, where the
test suites for yaya depended on the yaya-hedgehog library, which in turn
depended on yaya library. This works fine with Cabal in some contexts, but
causes problems in others.

It was resolved by moving the yaya test suites into the yaya-hedgehog package.

Therefore, this override to avoid the cycle in Nixpkgs is no longer necessary.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index e8c50ec0a804..0258ff192833 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -824,9 +824,6 @@ self: super: builtins.intersectAttrs super {
   # The test suite has undeclared dependencies on git.
   githash = dontCheck super.githash;
 
-  # Avoid infitite recursion with yaya.
-  yaya-hedgehog = super.yaya-hedgehog.override { yaya = dontCheck self.yaya; };
-
   # Avoid infitite recursion with tonatona.
   tonaparser = dontCheck super.tonaparser;
 
