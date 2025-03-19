From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] gigedit: 1.1.1 -> 1.2.1
Date: Wed, 19 Mar 2025 18:13:26 +0000
Message-ID: <391343.patch.47f1a58457c2@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/47f1a58457c2ba860908a251084cf1557e1f95b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gigedit/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gi/gigedit/package.nix b/pkgs/by-name/gi/gigedit/package.nix
index 47b756b6d72b..e2d69f0f8cf7 100644
--- a/pkgs/by-name/gi/gigedit/package.nix
+++ b/pkgs/by-name/gi/gigedit/package.nix
@@ -15,18 +15,19 @@
   libgig,
   libsndfile,
   libxslt,
+  linuxsampler,
 }:
 
 let
   gtkmm2_with_pango242 = gtkmm2.override { pangomm = pangomm_2_42; };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gigedit";
-  version = "1.1.1";
+  version = "1.2.1";
 
   src = fetchurl {
-    url = "https://download.linuxsampler.org/packages/${pname}-${version}.tar.bz2";
-    sha256 = "08db12crwf0dy1dbyrmivqqpg5zicjikqkmf2kb1ywpq0a9hcxrb";
+    url = "https://download.linuxsampler.org/packages/gigedit-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-pz+2gbVbPytuioXxNHQWE3Pml4r9JfwBIQcsbevWHkQ=";
   };
 
   preConfigure = "make -f Makefile.svn";
@@ -47,16 +48,17 @@ stdenv.mkDerivation rec {
     libgig
     libsndfile
     libxslt
+    linuxsampler
   ];
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  meta = {
     homepage = "http://www.linuxsampler.org";
     description = "Gigasampler file access library";
-    license = licenses.gpl2;
+    license = lib.licenses.gpl2;
     maintainers = [ ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     mainProgram = "gigedit";
   };
-}
+})
