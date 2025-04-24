From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] haskellPackages.ghc-prof: allow newer base and tasty*
Date: Thu, 24 Apr 2025 19:01:08 +0000
Message-ID: <401526.patch.f11e737bb424@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/f11e737bb424d7f928bed322f518efc4f3c5f2cf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4252f036dc29..7b333c895b18 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3110,6 +3110,10 @@ self: super:
     revision = null;
   }) super.sr-extra;
 
+  # Too strict bounds on base <4.19 and tasty <1.5
+  # https://github.com/maoe/ghc-prof/issues/25
+  ghc-prof = doJailbreak super.ghc-prof;
+
   # 2025-04-19: Tests randomly fail 6 out of 10 times
   coinor-clp = dontCheck super.coinor-clp;
 
