From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_10/13]_libwnck:_43.1_=E2=86=92_43.2?=
Date: Sat, 18 Jan 2025 03:30:13 +0000
Message-ID: <374709.patch.accfed389fdb@nixpkgs.nixlore.dev>
In-Reply-To: <374709@nixpkgs.nixlore.dev>
References: <374709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374709/commits/accfed389fdbbbf6fade72c26763377debab0b25
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libwnck/-/compare/43.1...43.2
---
 pkgs/development/libraries/libwnck/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libwnck/default.nix b/pkgs/development/libraries/libwnck/default.nix
index 853b3f45ddf0..5383aa71f863 100644
--- a/pkgs/development/libraries/libwnck/default.nix
+++ b/pkgs/development/libraries/libwnck/default.nix
@@ -15,6 +15,7 @@
   pango,
   cairo,
   libXres,
+  libXi,
   libstartup_notification,
   gettext,
   gobject-introspection,
@@ -23,7 +24,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libwnck";
-  version = "43.1";
+  version = "43.2";
 
   outputs = [
     "out"
@@ -33,8 +34,8 @@ stdenv.mkDerivation rec {
   outputBin = "dev";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    sha256 = "Y0tFh7c2ekk9OBjEtXdA2sBhU8+PJc1k9a8WtlfdaEU=";
+    url = "mirror://gnome/sources/libwnck/${lib.versions.major version}/libwnck-${version}.tar.xz";
+    sha256 = "VadETsH7uVwIbUCWc4jyMbXAu8jP+qCGv5KQrkSeUdU=";
   };
 
   nativeBuildInputs =
@@ -58,6 +59,7 @@ stdenv.mkDerivation rec {
     pango
     cairo
     libXres
+    libXi
   ];
 
   propagatedBuildInputs = [
@@ -71,7 +73,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = "libwnck";
     };
   };
 
