From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] haskell.packages.ghc9101.haddock-library: fix build
Date: Wed, 09 Apr 2025 19:22:58 +0000
Message-ID: <397451.patch.00c178b58bea@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/00c178b58beac278ce41c55f345c945a2bff22dd
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index b7c2124b7f3e..dd66bce5ba61 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -94,6 +94,10 @@ self: super: {
     assert super.cabal-install-parsers == "0.6.1.1";
     doJailbreak super.cabal-install-parsers;
   floskell = doJailbreak super.floskell; # base <4.20
+  # 2025-04-09: filepath <1.5
+  haddock-library =
+    assert super.haddock-library == "1.11.0";
+    doJailbreak super.haddock-library;
   spdx = doJailbreak super.spdx; # Cabal-syntax < 3.13
   tasty-coverage = doJailbreak super.tasty-coverage; # base <4.20, filepath <1.5
   tree-diff = doJailbreak super.tree-diff; # base <4.20
