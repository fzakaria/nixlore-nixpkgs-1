From: "hellwolf" <hellwolf@freehell.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] reported GHC bug wrt generic-lens package
Date: Sat, 05 Apr 2025 20:56:07 +0000
Message-ID: <396423.patch.bddfe206bae6@nixpkgs.nixlore.dev>
In-Reply-To: <396423@nixpkgs.nixlore.dev>
References: <396423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396423/commits/bddfe206bae60814a729a73b5ef1bd0f26a6a4ac
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 5813e29d8ffe..322dc986af9a 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -151,7 +151,7 @@ with haskellLib;
     ];
   }) super.generic-arbitrary;
 
-  # Unreported: GHC crashes
+  # https://gitlab.haskell.org/ghc/ghc/-/issues/25930
   generic-lens = dontCheck super.generic-lens;
 
   # Cabal 3.14 regression (incorrect datadir in tests): https://github.com/haskell/cabal/issues/10717
