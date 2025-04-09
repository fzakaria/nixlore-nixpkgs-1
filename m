From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] haskell.packages.ghc9101.extensions: fix build
Date: Wed, 09 Apr 2025 19:22:56 +0000
Message-ID: <397451.patch.a36992b4dc4b@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/a36992b4dc4b70350ecc25b1563ceda882651b9d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index fa956072fb56..c90ab6d3b71d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -64,7 +64,8 @@ self: super: {
 
   # Upgrade to accommodate new core library versions, where the authors have
   # already made the relevant changes.
-  extensions = doDistribute self.extensions_0_1_0_2;
+  # 2025-04-09: jailbreak to allow hedgehog >= 1.5, hspec-hedgehog >=0.2
+  extensions = doJailbreak (doDistribute self.extensions_0_1_0_2);
   # Test suite tightens bound on Diff
   fourmolu = dontCheck (doDistribute self.fourmolu_0_17_0_0);
   ghc-lib = doDistribute self.ghc-lib_9_10_1_20250103;
