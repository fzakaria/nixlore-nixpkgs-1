From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell.packages.ghc912.feed: jailbreak t avoid bounds on time, base
Date: Sat, 10 May 2025 23:04:48 +0000
Message-ID: <406003.patch.eadc9140b602@nixpkgs.nixlore.dev>
In-Reply-To: <406003@nixpkgs.nixlore.dev>
References: <406003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406003/commits/eadc9140b60281f463025ee352dfb88e30f2ef5c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 19dcf50b5bf3..3898f24c6a74 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -103,6 +103,8 @@ with haskellLib;
 
   lucid = doJailbreak super.lucid; # base <4.21
   extensions_0_1_0_3 = doJailbreak super.extensions_0_1_0_3; # hedgehog >=1.0 && <1.5, hspec-hedgehog >=0.0.1 && <0.2
+  # https://github.com/haskell-party/feed/issues/73
+  feed = doJailbreak super.feed; # base, time
   hie-compat = doJailbreak super.hie-compat; # base <4.21
   hiedb = doJailbreak super.hiedb; # base >=4.12 && <4.21, ghc >=8.6 && <9.11
   ed25519 = doJailbreak super.ed25519; # https://github.com/thoughtpolice/hs-ed25519/issues/39
