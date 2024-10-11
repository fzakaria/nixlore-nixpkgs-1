From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccid: 1.5.5 -> 1.6.1
Date: Fri, 11 Oct 2024 10:43:29 +0000
Message-ID: <347900.patch.077fdd237f1d@nixpkgs.nixlore.dev>
In-Reply-To: <347900@nixpkgs.nixlore.dev>
References: <347900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347900/commits/077fdd237f1dfdfab0aa7f615ae09db3a5966c2c
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccid/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cc/ccid/package.nix b/pkgs/by-name/cc/ccid/package.nix
index af3afd1b24ac..d2ae6be01fe9 100644
--- a/pkgs/by-name/cc/ccid/package.nix
+++ b/pkgs/by-name/cc/ccid/package.nix
@@ -13,16 +13,16 @@
 
 stdenv.mkDerivation rec {
   pname = "ccid";
-  version = "1.5.5";
+  version = "1.6.1";
 
   src = fetchurl {
-    url = "https://ccid.apdu.fr/files/${pname}-${version}.tar.bz2";
-    hash = "sha256-GUcI91/jadRd18Feiz6Kfbi0nPxVV1dMoqLnbvEsoMo=";
+    url = "https://ccid.apdu.fr/files/${pname}-${version}.tar.xz";
+    hash = "sha256-LsqPsH6P58DTna6sp7l81zxA7Ztyc4okrT3L38kY4eo=";
   };
 
   postPatch = ''
     patchShebangs .
-    substituteInPlace src/Makefile.in --replace-fail /bin/echo echo
+    substituteInPlace src/Makefile.am --replace-fail /bin/echo echo
   '';
 
   configureFlags = [
