From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_gedit:_48.0_=E2=86=92_48.1?=
Date: Sun, 08 Dec 2024 12:53:37 +0000
Message-ID: <363201.patch.f74bd181b828@nixpkgs.nixlore.dev>
In-Reply-To: <363201@nixpkgs.nixlore.dev>
References: <363201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363201/commits/f74bd181b828c379ae6b1243218ce92705b62b61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/World/gedit/gedit/-/compare/48.0...48.1
---
 pkgs/by-name/ge/gedit/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ge/gedit/package.nix b/pkgs/by-name/ge/gedit/package.nix
index 7a1edc7294b1..6a7f4e4c7509 100644
--- a/pkgs/by-name/ge/gedit/package.nix
+++ b/pkgs/by-name/ge/gedit/package.nix
@@ -21,7 +21,6 @@
 , ninja
 , gnome
 , gspell
-, perl
 , itstool
 , desktop-file-utils
 , vala
@@ -29,13 +28,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gedit";
-  version = "48.0";
+  version = "48.1";
 
   outputs = [ "out" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/gedit/${lib.versions.major version}/gedit-${version}.tar.xz";
-    sha256 = "/g/vm3sHmRINuGrok6BgA2oTRFNS3tkWm6so04rPDoA=";
+    hash = "sha256-lx56wmvAo6Pe0np1Y3ckFWh9sOWgkrRUflsQpVhYswo=";
   };
 
   patches = [
@@ -50,7 +49,6 @@ stdenv.mkDerivation rec {
     libxml2
     meson
     ninja
-    perl
     pkg-config
     python3
     vala
@@ -77,9 +75,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     chmod +x build-aux/meson/post_install.py
-    chmod +x plugins/externaltools/scripts/gedit-tool-merge.pl
     patchShebangs build-aux/meson/post_install.py
-    patchShebangs plugins/externaltools/scripts/gedit-tool-merge.pl
   '';
 
   # Reliably fails to generate gedit-file-browser-enum-types.h in time
