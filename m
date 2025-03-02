From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_12/13]_libmediaart:_1.9.6_=E2=86=92_1.9.7?=
Date: Sun, 02 Mar 2025 02:01:57 +0000
Message-ID: <386284.patch.bffd4b701ffa@nixpkgs.nixlore.dev>
In-Reply-To: <386284@nixpkgs.nixlore.dev>
References: <386284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386284/commits/bffd4b701ffafee7576f9f9ebf6e69df33697d99
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libmediaart/-/compare/1.9.6...1.9.7
---
 pkgs/by-name/li/libmediaart/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libmediaart/package.nix b/pkgs/by-name/li/libmediaart/package.nix
index 1e84e68401f7..25f44cd3385d 100644
--- a/pkgs/by-name/li/libmediaart/package.nix
+++ b/pkgs/by-name/li/libmediaart/package.nix
@@ -8,7 +8,7 @@
   pkg-config,
   vala,
   gtk-doc,
-  docbook_xsl,
+  docbook-xsl-nons,
   docbook_xml_dtd_412,
   glib,
   gdk-pixbuf,
@@ -16,9 +16,9 @@
   gnome,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libmediaart";
-  version = "1.9.6";
+  version = "1.9.7";
 
   outputs = [
     "out"
@@ -27,8 +27,8 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "w7xQJdfbOAWH+cjrgAxhH2taFta0t4/P+T9ih2pnfxc=";
+    url = "mirror://gnome/sources/libmediaart/${lib.versions.majorMinor finalAttrs.version}/libmediaart-${finalAttrs.version}.tar.xz";
+    sha256 = "K0Pdn1Tw2NC4nirduDNBqwbXuYyxsucEODWEr5xWD2s=";
   };
 
   nativeBuildInputs =
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
       pkg-config
       vala
       gtk-doc
-      docbook_xsl
+      docbook-xsl-nons
       docbook_xml_dtd_412
       gobject-introspection
     ]
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "libmediaart";
       versionPolicy = "none";
     };
   };
@@ -68,4 +68,4 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2;
     platforms = platforms.unix;
   };
-}
+})
