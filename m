From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] taler-merchant: 0.12.0 -> 0.13.0, use packaged wallet
Date: Thu, 29 Aug 2024 13:25:36 +0000
Message-ID: <338184.patch.2a739db30331@nixpkgs.nixlore.dev>
In-Reply-To: <338184@nixpkgs.nixlore.dev>
References: <338184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338184/commits/2a739db30331737e4d33852ec42b828dd2150a80
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taler-merchant/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ta/taler-merchant/package.nix b/pkgs/by-name/ta/taler-merchant/package.nix
index 2154731dc028..60350fcf5794 100644
--- a/pkgs/by-name/ta/taler-merchant/package.nix
+++ b/pkgs/by-name/ta/taler-merchant/package.nix
@@ -5,6 +5,7 @@
   gnunet,
   qrencode,
   taler-exchange,
+  taler-wallet-core,
   libtool,
   pkg-config,
   autoreconfHook,
@@ -12,23 +13,15 @@
   jq,
 }:
 
-let
-  taler-wallet-core = fetchgit {
-    url = "https://git.taler.net/wallet-core.git";
-    # https://taler.net/en/news/2024-23.html
-    rev = "v0.12.7";
-    hash = "sha256-5fyPPrRCKvHTgipIpKqHX3iH5f+wTuyfsAKgKmvl1nI=";
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "taler-merchant";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchgit {
     url = "https://git.taler.net/merchant.git";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-BNIVlL+YPqqRZUhHOR/eH38dSHn/kNyCbMyz0ICxAMk=";
+    hash = "sha256-N3atOOE21OEks3G1LPOM5qo/kq0D5D9gmTfURCBZx6M=";
   };
 
   postUnpack = ''
