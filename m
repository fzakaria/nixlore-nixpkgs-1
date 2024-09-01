From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamin: fix src and homepage urls
Date: Sun, 01 Sep 2024 05:55:36 +0000
Message-ID: <338748.patch.eb9a64987126@nixpkgs.nixlore.dev>
In-Reply-To: <338748@nixpkgs.nixlore.dev>
References: <338748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338748/commits/eb9a649871261fa13d24b6e771316388df8cd6fa
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gamin/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/gamin/default.nix b/pkgs/development/libraries/gamin/default.nix
index e2d32fd64527..9a93eb066c68 100644
--- a/pkgs/development/libraries/gamin/default.nix
+++ b/pkgs/development/libraries/gamin/default.nix
@@ -1,12 +1,12 @@
 { lib, stdenv, fetchurl, fetchpatch, pkg-config, glib, autoreconfHook }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gamin";
   version = "0.1.10";
 
   src = fetchurl {
-    url = "https://www.gnome.org/~veillard/gamin/sources/gamin-${version}.tar.gz";
-    sha256 = "18cr51y5qacvs2fc2p1bqv32rs8bzgs6l67zhasyl45yx055y218";
+    url = "mirror://gnome/sources/gamin/${lib.versions.majorMinor finalAttrs.version}/gamin-${finalAttrs.version}.tar.gz";
+    hash = "sha256-KAhfCui+EOq1gv8YavT7C+ksxsYrXMGc0JspXHwomaE=";
   };
 
   nativeBuildInputs = [ pkg-config autoreconfHook ];
@@ -40,11 +40,11 @@ stdenv.mkDerivation rec {
 
 
   meta = with lib; {
-    homepage    = "https://people.gnome.org/~veillard/gamin/";
+    homepage    = "https://gitlab.gnome.org/Archive/gamin";
     description = "File and directory monitoring system";
     maintainers = with maintainers; [ lovek323 ];
     license = licenses.gpl2;
     platforms   = platforms.unix;
   };
-}
+})
 
