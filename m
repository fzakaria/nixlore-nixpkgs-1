From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_05/13]_goffice:_0.10.57_=E2=86=92_0.10.59?=
Date: Sun, 02 Mar 2025 02:01:50 +0000
Message-ID: <386284.patch.cca60bcbcc9d@nixpkgs.nixlore.dev>
In-Reply-To: <386284@nixpkgs.nixlore.dev>
References: <386284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386284/commits/cca60bcbcc9d5b0e71403f869fe004130c49fcee
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/goffice/-/compare/GOFFICE_0_10_57...GOFFICE_0_10_59
---
 pkgs/by-name/go/goffice/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/goffice/package.nix b/pkgs/by-name/go/goffice/package.nix
index b578372332e6..c4b32ac0115e 100644
--- a/pkgs/by-name/go/goffice/package.nix
+++ b/pkgs/by-name/go/goffice/package.nix
@@ -16,11 +16,12 @@
   gnome,
   autoreconfHook,
   gtk-doc,
+  gnumeric,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "goffice";
-  version = "0.10.57";
+  version = "0.10.59";
 
   outputs = [
     "out"
@@ -29,8 +30,8 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-Zr/X4x0vZ1bVpiw2cDg8u6ArPLTBBClQGSqAG3Kjyas=";
+    url = "mirror://gnome/sources/goffice/${lib.versions.majorMinor finalAttrs.version}/goffice-${finalAttrs.version}.tar.xz";
+    hash = "sha256-sI9xczJVlLcfu+pHajC1sxIMPa3/XAom0UDk5SSRZiI=";
   };
 
   nativeBuildInputs = [
@@ -60,9 +61,13 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "goffice";
       versionPolicy = "odd-unstable";
     };
+
+    tests = {
+      inherit gnumeric;
+    };
   };
 
   meta = {
@@ -78,4 +83,4 @@ stdenv.mkDerivation rec {
 
     platforms = lib.platforms.unix;
   };
-}
+})
