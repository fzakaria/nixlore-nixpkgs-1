From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] haskell.packages.ghc9101.cabal-install-parsers: fix build
Date: Wed, 09 Apr 2025 19:22:57 +0000
Message-ID: <397451.patch.936bad90890e@nixpkgs.nixlore.dev>
In-Reply-To: <397451@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451/commits/936bad90890e9cb662f2c54f34530520eac2ba91
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index c90ab6d3b71d..b7c2124b7f3e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -89,6 +89,10 @@ self: super: {
   # Jailbreaks
   #
   base64 = doJailbreak super.base64; # base <4.20
+  # 2025-04-09: base <4.20, containers <0.7, filepath <1.5, Cabal-syntax <3.11
+  cabal-install-parsers =
+    assert super.cabal-install-parsers == "0.6.1.1";
+    doJailbreak super.cabal-install-parsers;
   floskell = doJailbreak super.floskell; # base <4.20
   spdx = doJailbreak super.spdx; # Cabal-syntax < 3.13
   tasty-coverage = doJailbreak super.tasty-coverage; # base <4.20, filepath <1.5
