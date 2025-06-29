From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acsccid: 1.1.8 -> 1.1.11
Date: Sun, 29 Jun 2025 04:02:48 +0000
Message-ID: <420911.patch.dced40526c72@nixpkgs.nixlore.dev>
In-Reply-To: <420911@nixpkgs.nixlore.dev>
References: <420911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420911/commits/dced40526c72486758990e59965903c0cfc053e6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/acshk/acsccid/compare/refs/tags/v1.1.8...refs/tags/v1.1.11
---
 pkgs/by-name/ac/acsccid/package.nix | 31 +++++++++++------------------
 1 file changed, 12 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ac/acsccid/package.nix b/pkgs/by-name/ac/acsccid/package.nix
index 8505cce2e71b..94bcfc25a46f 100644
--- a/pkgs/by-name/ac/acsccid/package.nix
+++ b/pkgs/by-name/ac/acsccid/package.nix
@@ -1,8 +1,9 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchurl,
   autoconf,
+  autoconf-archive,
   automake,
   libtool,
   gettext,
@@ -14,20 +15,19 @@
   libiconv,
 }:
 
-stdenv.mkDerivation rec {
-  version = "1.1.8";
+stdenv.mkDerivation (finalAttrs: {
+  version = "1.1.11";
   pname = "acsccid";
 
-  src = fetchFromGitHub {
-    owner = "acshk";
-    repo = "acsccid";
-    tag = "v${version}";
-    sha256 = "12aahrvsk21qgpjwcrr01s742ixs44nmjkvcvqyzhqb307x1rrn3";
+  src = fetchurl {
+    url = "mirror://sourceforge/acsccid/acsccid-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-L82m7R9dLwfiArUfmmAKYcg+GnOpb1HtD55PeBycEoI=";
   };
 
   nativeBuildInputs = [
     pkg-config
     autoconf
+    autoconf-archive
     automake
     libtool
     gettext
@@ -51,19 +51,12 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   postPatch = ''
-    sed -e s_/bin/echo_echo_g -i src/Makefile.am
+    substituteInPlace src/Makefile.in \
+      --replace-fail '$(INSTALL_UDEV_RULE_FILE)' ""
     patchShebangs src/convert_version.pl
     patchShebangs src/create_Info_plist.pl
   '';
 
-  preConfigure = ''
-    libtoolize --force
-    aclocal
-    autoheader
-    automake --force-missing --add-missing
-    autoconf
-  '';
-
   meta = {
     description = "PC/SC driver for Linux/Mac OS X and it supports ACS CCID smart card readers";
     longDescription = ''
@@ -79,9 +72,9 @@ stdenv.mkDerivation rec {
         services.pcscd.enable = true;
         services.pcscd.plugins = [ pkgs.acsccid ];
     '';
-    homepage = src.meta.homepage;
+    homepage = "http://acsccid.sourceforge.net";
     license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.unix;
   };
-}
+})
