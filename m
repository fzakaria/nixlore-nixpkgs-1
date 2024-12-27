From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libdwg: modernize derivation
Date: Fri, 27 Dec 2024 23:14:29 +0000
Message-ID: <368670.patch.90d8a360ec0c@nixpkgs.nixlore.dev>
In-Reply-To: <368670@nixpkgs.nixlore.dev>
References: <368670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368670/commits/90d8a360ec0c773c4d399521f4834de0d66c8528
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdwg/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libdwg/package.nix b/pkgs/by-name/li/libdwg/package.nix
index 97fe2958807e..2010dd985301 100644
--- a/pkgs/by-name/li/libdwg/package.nix
+++ b/pkgs/by-name/li/libdwg/package.nix
@@ -5,12 +5,12 @@
   indent,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libdwg";
   version = "0.6";
 
   src = fetchurl {
-    url = "mirror://sourceforge/libdwg/libdwg-${version}.tar.bz2";
+    url = "mirror://sourceforge/libdwg/libdwg-${finalAttrs.version}.tar.bz2";
     sha256 = "0l8ks1x70mkna1q7mzy1fxplinz141bd24qhrm1zkdil74mcsryc";
   };
 
@@ -39,10 +39,10 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    description = "Library reading dwg files";
+    description = "Library to read DWG files";
     homepage = "http://libdwg.sourceforge.net/en/";
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.marcweber ];
     platforms = lib.platforms.linux;
   };
-}
+})
