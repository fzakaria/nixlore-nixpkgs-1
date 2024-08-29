From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] taler-merchant: use `finalAttrs`, remove `with lib;`
Date: Thu, 29 Aug 2024 13:25:34 +0000
Message-ID: <338184.patch.246409c5cc5a@nixpkgs.nixlore.dev>
In-Reply-To: <338184@nixpkgs.nixlore.dev>
References: <338184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338184/commits/246409c5cc5af47a4f438e6135fdb2b366f9ee75
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taler-merchant/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ta/taler-merchant/package.nix b/pkgs/by-name/ta/taler-merchant/package.nix
index dcc45968894f..2154731dc028 100644
--- a/pkgs/by-name/ta/taler-merchant/package.nix
+++ b/pkgs/by-name/ta/taler-merchant/package.nix
@@ -13,8 +13,6 @@
 }:
 
 let
-  version = "0.12.0";
-
   taler-wallet-core = fetchgit {
     url = "https://git.taler.net/wallet-core.git";
     # https://taler.net/en/news/2024-23.html
@@ -22,13 +20,13 @@ let
     hash = "sha256-5fyPPrRCKvHTgipIpKqHX3iH5f+wTuyfsAKgKmvl1nI=";
   };
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "taler-merchant";
-  inherit version;
+  version = "0.12.0";
 
   src = fetchgit {
     url = "https://git.taler.net/merchant.git";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
     hash = "sha256-BNIVlL+YPqqRZUhHOR/eH38dSHn/kNyCbMyz0ICxAMk=";
   };
@@ -88,7 +86,7 @@ stdenv.mkDerivation {
 
   checkTarget = "check";
 
-  meta = with lib; {
+  meta = {
     description = ''
       This is the GNU Taler merchant backend. It provides the logic that should run
       at every GNU Taler merchant.  The GNU Taler merchant is a RESTful backend that
@@ -99,8 +97,8 @@ stdenv.mkDerivation {
     '';
     homepage = "https://taler.net/";
     changelog = "https://git.taler.net/merchant.git/tree/ChangeLog";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ astro ];
-    platforms = platforms.linux;
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ astro ];
+    platforms = lib.platforms.linux;
   };
-}
+})
