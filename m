From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/48] dontCheck `lifted-base` because GHC 9.8 can't compile test suite
Date: Tue, 12 Dec 2023 04:42:30 +0000
Message-ID: <273710.patch.ff3321176974@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/ff332117697430a259b4f9ff9a2b902a776bf487
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/basvandijk/lifted-base/issues/36
---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 9a8f7ef05b9f..04b1e46f60c4 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -89,6 +89,9 @@ self: super: {
   hw-fingertree-strict = doJailbreak super.hw-fingertree-strict; # deepseq >=1.4 && <1.5
   hw-prim = doJailbreak super.hw-prim; # ghc-prim >=0.5 && <0.11
 
+  # Can't compile test suite: https://github.com/basvandijk/lifted-base/issues/36
+  lifted-base = dontCheck super.lifted-base;
+
   newtype-generics = doJailbreak super.newtype-generics; # base >=4.9 && <4.19
 
   wl-pprint-extras = doJailbreak super.wl-pprint-extras; # containers >=0.4 && <0.6 is too tight; https://github.com/ekmett/wl-pprint-extras/issues/17
