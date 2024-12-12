From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libagar: 1.5.0 -> 1.7.0
Date: Thu, 12 Dec 2024 15:20:48 +0000
Message-ID: <364622.patch.942201df334b@nixpkgs.nixlore.dev>
In-Reply-To: <364622@nixpkgs.nixlore.dev>
References: <364622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364622/commits/942201df334b02e1a5b3fce7dda1fb6fa894b9f1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libagar/default.nix | 48 ++++++-------------
 .../libraries/libagar/libagar_test.nix        | 25 ++--------
 2 files changed, 20 insertions(+), 53 deletions(-)

diff --git a/pkgs/development/libraries/libagar/default.nix b/pkgs/development/libraries/libagar/default.nix
index 70692f514424..852a2f761f0d 100644
--- a/pkgs/development/libraries/libagar/default.nix
+++ b/pkgs/development/libraries/libagar/default.nix
@@ -4,50 +4,36 @@
   fetchurl,
   pkg-config,
   libtool,
-  perl,
-  bsdbuild,
   gettext,
-  mandoc,
   libpng,
   libjpeg,
-  libXinerama,
   freetype,
   SDL,
   libGL,
-  libsndfile,
-  portaudio,
+  xorg,
   libmysqlclient,
   fontconfig,
+  perl,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "libagar";
-  version = "1.5.0";
+  version = "1.7.0";
 
   src = fetchurl {
-    url = "http://stable.hypertriton.com/agar/agar-${finalAttrs.version}.tar.gz";
-    sha256 = "001wcqk5z67qg0raw9zlwmv62drxiwqykvsbk10q2mrc6knjsd42";
+    url = "https://stable.hypertriton.com/agar/agar-${finalAttrs.version}.tar.gz";
+    hash = "sha256-FzE9IjteqU+foDA93YLtyO4OfMF5U984pe5rZ8uElEY=";
   };
 
   preConfigure = ''
-    substituteInPlace configure.in \
-      --replace '_BSD_SOURCE' '_DEFAULT_SOURCE'
-    cat configure.in | ${bsdbuild}/bin/mkconfigure > configure
+    substituteInPlace configure \
+      --replace-fail '_BSD_SOURCE' '_DEFAULT_SOURCE'
   '';
 
   configureFlags = [
-    "--with-libtool=${libtool}/bin/libtool"
-    "--enable-nls=yes"
-    "--with-gettext=${gettext}"
+    "--enable-nls=no"
     "--with-jpeg=${libjpeg.dev}"
     "--with-gl=${libGL}"
     "--with-mysql=${libmysqlclient}"
-    "--with-manpages=yes"
-  ];
-
-  outputs = [
-    "out"
-    "devdoc"
   ];
 
   nativeBuildInputs = [
@@ -57,26 +43,22 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    bsdbuild
     perl
-    libXinerama
+    xorg.libXinerama
     SDL
     libGL
     libmysqlclient
-    mandoc
-    freetype.dev
+    freetype
     libpng
-    libjpeg.dev
+    libjpeg
     fontconfig
-    portaudio
-    libsndfile
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Cross-platform GUI toolkit";
     homepage = "http://libagar.org/index.html";
-    license = with licenses; bsd3;
-    maintainers = with maintainers; [ ramkromberg ];
-    platforms = with platforms; linux;
+    license = with lib.licenses; [ bsd3 ];
+    maintainers = with lib.maintainers; [ ramkromberg ];
+    platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/development/libraries/libagar/libagar_test.nix b/pkgs/development/libraries/libagar/libagar_test.nix
index 8aabb6ae9ce8..2fd663cdb654 100644
--- a/pkgs/development/libraries/libagar/libagar_test.nix
+++ b/pkgs/development/libraries/libagar/libagar_test.nix
@@ -1,50 +1,35 @@
 {
   lib,
   stdenv,
-  bsdbuild,
   libagar,
   perl,
   libjpeg,
   libpng,
   openssl,
 }:
-
 stdenv.mkDerivation {
   pname = "libagar-test";
   inherit (libagar) version src;
 
   sourceRoot = "agar-${libagar.version}/tests";
 
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: textdlg.o:(.bss+0x0): multiple definition of `someString';
-  #     configsettings.o:(.bss+0x0): first defined here
-  # TODO: the workaround can be removed once nixpkgs updates to 1.6.0.
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  preConfigure = ''
-    substituteInPlace configure.in \
-      --replace '_BSD_SOURCE' '_DEFAULT_SOURCE'
-    cat configure.in | ${bsdbuild}/bin/mkconfigure > configure
-  '';
-
   configureFlags = [ "--with-agar=${libagar}" ];
 
   buildInputs = [
     perl
-    bsdbuild
     libagar
     libjpeg
     libpng
     openssl
   ];
 
-  meta = with lib; {
-    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+  meta = {
     description = "Tests for libagar";
     mainProgram = "agartest";
     homepage = "http://libagar.org/index.html";
-    license = with licenses; bsd3;
-    maintainers = with maintainers; [ ramkromberg ];
-    platforms = with platforms; linux;
+    license = with lib.licenses; [ bsd3 ];
+    maintainers = with lib.maintainers; [ ramkromberg ];
+    platforms = lib.platforms.linux;
+    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
   };
 }
