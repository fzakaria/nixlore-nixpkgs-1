From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] libreoffice: fix build under strictDeps
Date: Fri, 13 Jun 2025 20:06:15 +0000
Message-ID: <416534.patch.0d01d366a7ce@nixpkgs.nixlore.dev>
In-Reply-To: <416534@nixpkgs.nixlore.dev>
References: <416534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416534/commits/0d01d366a7ce9a5fd1056774f1c10b8bfee37f2c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an upcoming issue with KDE builds, where
we end up with a native libpng-apng earlier in the
search paths due to propagation

  libreoffice -> extra-cmake-modules -> qttools -> qtbase -> libpng-apng
---
 .../office/libreoffice/default.nix            | 53 ++++++++++++-------
 1 file changed, 33 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index e4903a823013..53b1944dcb56 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -101,6 +101,7 @@
   libetonyek,
   liborcus,
   libpng,
+  libxcrypt,
   langs ? [
     "ar"
     "ca"
@@ -378,16 +379,34 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace configure.ac --replace-fail distutils.sysconfig sysconfig
   '';
 
-  nativeBuildInputs = [
-    autoconf
-    automake
-    bison
-    fontforge
-    gdb
-    jdk21
-    libtool
-    pkg-config
-  ];
+  nativeBuildInputs =
+    [
+      ant
+      autoconf
+      automake
+      bison
+      flex
+      fontforge
+      gdb
+      gettext
+      gperf
+      icu
+      jdk21
+      libmysqlclient
+      libtool
+      libxml2
+      libxslt
+      perl
+      perlPackages.ArchiveZip
+      perlPackages.IOCompress
+      pkg-config
+      python311
+      unzip
+      zip
+    ]
+    ++ optionals kdeIntegration [
+      qtbase
+    ];
 
   buildInputs =
     finalAttrs.passthru.gst_packages
@@ -397,11 +416,8 @@ stdenv.mkDerivation (finalAttrs: {
       # propagated libpng
       # See: https://www.mail-archive.com/libreoffice@lists.freedesktop.org/msg334080.html
       (libpng.override { apngSupport = false; })
-      perlPackages.ArchiveZip
       coinmp
-      perlPackages.IOCompress
       abseil-cpp
-      ant
       bluez5
       boost
       box2d_2
@@ -414,15 +430,12 @@ stdenv.mkDerivation (finalAttrs: {
       dbus-glib
       expat
       file
-      flex
       fontconfig
       freetype
       getopt
-      gettext
       glib
       glm
       adwaita-icon-theme
-      gperf
       gpgme
       graphite2
       gtk3
@@ -433,6 +446,7 @@ stdenv.mkDerivation (finalAttrs: {
       lcms2
       libGL
       libGLU
+      libtool
       xorg.libX11
       xorg.libXaw
       xorg.libXdmcp
@@ -454,7 +468,6 @@ stdenv.mkDerivation (finalAttrs: {
       liblangtag
       libmspack
       libmwaw
-      libmysqlclient
       libodfgen
       liborcus
       xorg.libpthreadstubs
@@ -466,6 +479,7 @@ stdenv.mkDerivation (finalAttrs: {
       libwpd
       libwpg
       libwps
+      libxcrypt
       libxml2
       xorg.libxshmfence
       libxslt
@@ -481,17 +495,14 @@ stdenv.mkDerivation (finalAttrs: {
       openldap
       openssl
       pam
-      perl
       poppler
       libpq
       python311
       sane-backends
       unixODBC
-      unzip
       util-linux
       which
       xmlsec
-      zip
       zlib
     ]
     ++ optionals kdeIntegration [
@@ -691,6 +702,8 @@ stdenv.mkDerivation (finalAttrs: {
   # Wrapping is done in ./wrapper.nix
   dontWrapQtApps = true;
 
+  strictDeps = true;
+
   passthru = {
     inherit srcs;
     jdk = jre';
