From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_07/13]_gupnp-av:_0.14.1_=E2=86=92_0.14.3?=
Date: Sat, 18 Jan 2025 03:30:10 +0000
Message-ID: <374709.patch.91469d209154@nixpkgs.nixlore.dev>
In-Reply-To: <374709@nixpkgs.nixlore.dev>
References: <374709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374709/commits/91469d2091546d3a284cb91c07bca34d9cb3c067
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gupnp-av/-/compare/gupnp-av-0.14.1...gupnp-av-0.14.3
---
 pkgs/by-name/gu/gupnp-av/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gu/gupnp-av/package.nix b/pkgs/by-name/gu/gupnp-av/package.nix
index 59145c2c421a..bcfef88811f8 100644
--- a/pkgs/by-name/gu/gupnp-av/package.nix
+++ b/pkgs/by-name/gu/gupnp-av/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation rec {
   pname = "gupnp-av";
-  version = "0.14.1";
+  version = "0.14.3";
 
   outputs = [
     "out"
@@ -26,8 +26,8 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "t5zgzEsMZtnFS8Ihg6EOVwmgAR0q8nICWUjvyrM6Pk8=";
+    url = "mirror://gnome/sources/gupnp-av/${lib.versions.majorMinor version}/gupnp-av-${version}.tar.xz";
+    sha256 = "q+IEYEPmapUpNl2JBZvhIhnCGk7eDEdDcDsP2arxe7Q=";
   };
 
   nativeBuildInputs = [
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     docbook_xml_dtd_412
   ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
     glib
     libxml2
   ];
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "gupnp-av";
       versionPolicy = "odd-unstable";
     };
   };
