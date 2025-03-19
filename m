From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] cups-bjnp: 1.2.2 -> 2.0.3
Date: Wed, 19 Mar 2025 18:12:48 +0000
Message-ID: <391343.patch.29a9c52778f8@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/29a9c52778f8ac9de7bf6a3442f6925e1f206de4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-bjnp/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cu/cups-bjnp/package.nix b/pkgs/by-name/cu/cups-bjnp/package.nix
index 8702daa4884a..6a751adf7fdd 100644
--- a/pkgs/by-name/cu/cups-bjnp/package.nix
+++ b/pkgs/by-name/cu/cups-bjnp/package.nix
@@ -5,23 +5,29 @@
   cups,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cups-bjnp";
-  version = "1.2.2";
+  version = "2.0.3";
 
   src = fetchurl {
-    url = "mirror://sourceforge/cups-bjnp/cups-bjnp-${version}.tar.gz";
-    sha256 = "0sb0vm1sf8ismzd9ba33qswxmsirj2z1b7lnyrc9v5ixm7q0bnrm";
+    url = "mirror://sourceforge/cups-bjnp/cups-bjnp-${finalAttrs.version}.tar.gz";
+    hash = "sha256-yRSy/Z2OJs4i8t9iRNne/uwx7ppTYPcj7ss7APIWhQA=";
   };
 
-  preConfigure = ''configureFlags="--with-cupsbackenddir=$out/lib/cups/backend"'';
+  preConfigure = ''
+    mkdir -p $out/lib/cups/backend
+    configureFlags="--with-cupsbackenddir=$out/lib/cups/backend"
+  '';
 
   buildInputs = [ cups ];
+
   env.NIX_CFLAGS_COMPILE = toString [
     "-include stdio.h"
     "-Wno-error=stringop-truncation"
     "-Wno-error=deprecated-declarations"
     "-Wno-unused-variable"
+    "-Wno-error=address"
+    "-Wno-error=dangling-pointer"
   ];
 
   meta = {
@@ -34,4 +40,4 @@ stdenv.mkDerivation rec {
     homepage = "http://cups-bjnp.sourceforge.net";
     platforms = lib.platforms.linux;
   };
-}
+})
