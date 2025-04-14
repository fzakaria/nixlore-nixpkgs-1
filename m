From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] haskell.packages.ghc94.haskell-language-server: also upgrade Cabal
Date: Mon, 14 Apr 2025 20:45:55 +0000
Message-ID: <398668.patch.23b1f22162d4@nixpkgs.nixlore.dev>
In-Reply-To: <398668@nixpkgs.nixlore.dev>
References: <398668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398668/commits/23b1f22162d43f12dc469747c57bc06d39dc2a75
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haskell.packages.ghc94.haskell-language-server.scope.cabal-install-parsers
depends on Cabal >= 3.10 && < 3.11 directly as well.
---
 pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index bded21c8d18a..aab525dabf96 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -128,6 +128,7 @@ in
       let
         hls_overlay = lself: lsuper: {
           Cabal-syntax = lself.Cabal-syntax_3_10_3_0;
+          Cabal = lself.Cabal_3_10_3_0;
         };
       in
       lib.mapAttrs (_: pkg: doDistribute (pkg.overrideScope hls_overlay)) {
