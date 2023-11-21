From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_053/100]_libpeas2:_1.99.0_=E2=86=92_1.99.1?=
Date: Tue, 21 Nov 2023 19:50:41 +0000
Message-ID: <269032.patch.42fe6c4a0a27@nixpkgs.nixlore.dev>
In-Reply-To: <269032@nixpkgs.nixlore.dev>
References: <269032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269032/commits/42fe6c4a0a270aa2f482038e576f439c9d640dc9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libpeas/-/compare/1.99.0...1.99.1

Require mozjs115.

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
Changelog-reviewed-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/development/libraries/libpeas/2.x.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/libpeas/2.x.nix b/pkgs/development/libraries/libpeas/2.x.nix
index 2bc9ac8d52ab..6f92c5c7a778 100644
--- a/pkgs/development/libraries/libpeas/2.x.nix
+++ b/pkgs/development/libraries/libpeas/2.x.nix
@@ -10,19 +10,19 @@
 , glib
 , lua5_1
 , python3
-, spidermonkey_102
+, spidermonkey_115
 , gnome
 }:
 
 stdenv.mkDerivation rec {
   pname = "libpeas";
-  version = "1.99.0";
+  version = "1.99.1";
 
   outputs = [ "out" "dev" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-BODO8oG8kCYo4IU+0+e8KOSrYxFjgUCb/UDBrEvdMnQ=";
+    hash = "sha256-81O9usCGjFQziwZ6OmuEWr+kKfFRHN+AVgML7j8qUvo=";
   };
 
   depsBuildBuild = [
@@ -44,6 +44,7 @@ stdenv.mkDerivation rec {
     lua5_1.pkgs.lgi
     python3
     python3.pkgs.pygobject3
+    spidermonkey_115
   ];
 
   propagatedBuildInputs = [
@@ -55,10 +56,6 @@ stdenv.mkDerivation rec {
     "-Dgtk_doc=true"
   ];
 
-  # Direct usage in `loaders/gjs/peas-plugin-loader-gjs.cpp`.
-  # https://gitlab.gnome.org/GNOME/libpeas/-/issues/51
-  env.NIX_CFLAGS_COMPILE = "-I${spidermonkey_102.dev}/include/mozjs-102";
-
   postPatch = ''
     # Checks lua51 and lua5.1 executable but we have non of them.
     substituteInPlace meson.build --replace \
