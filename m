From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] windowmaker: "remove" dockapps
Date: Tue, 20 Aug 2024 01:10:49 +0000
Message-ID: <335961.patch.cf9a5c54d61c@nixpkgs.nixlore.dev>
In-Reply-To: <335961@nixpkgs.nixlore.dev>
References: <335961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335961/commits/cf9a5c54d61cbd14198c48354a431a7a0e8a6410
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the next commits I will add them again in a new, cleaner framework.
---
 .../wi/windowmaker/dockapps/AlsaMixer-app.nix | 47 -----------------
 .../wi/windowmaker/dockapps/cputnik.nix       | 46 ----------------
 .../wi/windowmaker/dockapps/default.nix       | 29 -----------
 .../wi/windowmaker/dockapps/libdockapp.nix    | 36 -------------
 .../wi/windowmaker/dockapps/wmCalClock.nix    | 44 ----------------
 .../wi/windowmaker/dockapps/wmcube.nix        | 48 -----------------
 .../wi/windowmaker/dockapps/wmsm-app.nix      | 52 -------------------
 .../wi/windowmaker/dockapps/wmsystemtray.nix  | 40 --------------
 pkgs/by-name/wi/windowmaker/package.nix       |  4 --
 9 files changed, 346 deletions(-)
 delete mode 100644 pkgs/by-name/wi/windowmaker/dockapps/AlsaMixer-app.nix
 delete mode 100644 pkgs/by-name/wi/windowmaker/dockapps/cputnik.nix
 delete mode 100644 pkgs/by-name/wi/windowmaker/dockapps/default.nix
 delete mode 100644 pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix
 delete mode 100644 pkgs/by-name/wi/windowmaker/dockapps/wmCalClock.nix
 delete mode 100644 pkgs/by-name/wi/windowmaker/dockapps/wmcube.nix
 delete mode 100644 pkgs/by-name/wi/windowmaker/dockapps/wmsm-app.nix
 delete mode 100644 pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix

diff --git a/pkgs/by-name/wi/windowmaker/dockapps/AlsaMixer-app.nix b/pkgs/by-name/wi/windowmaker/dockapps/AlsaMixer-app.nix
deleted file mode 100644
index a6b78b70b244..000000000000
--- a/pkgs/by-name/wi/windowmaker/dockapps/AlsaMixer-app.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib
-, stdenv
-, alsa-lib
-, dockapps-sources
-, libX11
-, libXext
-, libXpm
-, pkg-config
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "AlsaMixer.app";
-
-  inherit (dockapps-sources) version src;
-
-  sourceRoot = "${finalAttrs.src.name}/AlsaMixer.app";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    alsa-lib
-    libX11
-    libXpm
-    libXext
-  ];
-
-  hardeningDisable = [ "fortify" ];
-
-  dontConfigure = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -D -t ${placeholder "out"}/bin/ AlsaMixer.app
-    pushd ${placeholder "out"}/bin
-    ln -vs AlsaMixer.app AlsaMixer
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Alsa mixer application for Windowmaker";
-    homepage = "https://www.dockapps.net/alsamixerapp";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/cputnik.nix b/pkgs/by-name/wi/windowmaker/dockapps/cputnik.nix
deleted file mode 100644
index 0c969bf1c105..000000000000
--- a/pkgs/by-name/wi/windowmaker/dockapps/cputnik.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib
-, stdenv
-, dockapps-sources
-, libX11
-, libXext
-, libXpm
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "cputnik";
-
-  inherit (dockapps-sources) version src;
-
-  sourceRoot = "${finalAttrs.src.name}/cputnik/src";
-
-  buildInputs = [
-    libX11
-    libXpm
-    libXext
-  ];
-
-  preBuild = ''
-    makeFlagsArray+=(
-      INCS="-I${libX11.dev}/include -I${libXext.dev}/include -I${libXpm.dev}/include"
-      LIBS="-L${libX11}/lib -L${libXext}/lib -L${libXpm}/lib -lX11 -lXpm -lXext"
-    )
-  '';
-
-  hardeningDisable = [ "format" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 -t $out/bin/ cputnik
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Calendar clock with antialiased text";
-    homepage = "https://www.dockapps.net/wmcalclock";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/default.nix b/pkgs/by-name/wi/windowmaker/dockapps/default.nix
deleted file mode 100644
index d927fd951fdf..000000000000
--- a/pkgs/by-name/wi/windowmaker/dockapps/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, pkgs }:
-
-lib.makeScope pkgs.newScope (self: {
-
-  dockapps-sources = {
-    pname = "dockapps-sources";
-    version = "2023-10-11"; # Shall correspond to src.rev
-
-    src = pkgs.fetchFromRepoOrCz {
-      repo = "dockapps";
-      rev = "1bbb32008ecb58acaec9ea70e00b4ea1735408fc";
-      hash = "sha256-BLUDe/cIIuh9mCtafbcBSDatUXSRD83FeyYhcbem5FU=";
-    };
-  };
-
-  AlsaMixer-app = self.callPackage ./AlsaMixer-app.nix { };
-
-  cputnik = self.callPackage ./cputnik.nix { };
-
-  libdockapp = self.callPackage ./libdockapp.nix { };
-
-  wmCalClock = self.callPackage ./wmCalClock.nix { };
-
-  wmcube = self.callPackage ./wmcube.nix { };
-
-  wmsm-app = self.callPackage ./wmsm-app.nix { };
-
-  wmsystemtray = self.callPackage ./wmsystemtray.nix { };
-})
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix b/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix
deleted file mode 100644
index 73c1571ff958..000000000000
--- a/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, stdenv
-, autoreconfHook
-, dockapps-sources
-, fontutil
-, libX11
-, libXext
-, libXpm
-, mkfontdir
-, pkg-config
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libdockapp";
-
-  inherit (dockapps-sources) version src;
-
-  sourceRoot = "${finalAttrs.src.name}/libdockapp";
-
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
-
-  buildInputs = [ libX11 libXext libXpm fontutil mkfontdir ];
-
-  # There is a bug on --with-font
-  configureFlags = [
-    "--with-examples=no"
-    "--with-font=no"
-  ];
-
-  meta = {
-    description = "Library providing a framework for dockapps";
-    homepage = "https://www.dockapps.net/libdockapp";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/wmCalClock.nix b/pkgs/by-name/wi/windowmaker/dockapps/wmCalClock.nix
deleted file mode 100644
index fd46af14acc7..000000000000
--- a/pkgs/by-name/wi/windowmaker/dockapps/wmCalClock.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib
-, stdenv
-, dockapps-sources
-, libX11
-, libXext
-, libXpm
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wmCalClock";
-
-  inherit (dockapps-sources) version src;
-
-  sourceRoot = "${finalAttrs.src.name}/wmCalClock";
-
-  buildInputs = [
-    libX11
-    libXpm
-    libXext
-  ];
-
-  preBuild = ''
-    makeFlagsArray+=(
-      CC="cc"
-      INCDIR="-I${libX11.dev}/include -I${libXext.dev}/include -I${libXpm.dev}/include"
-      LIBDIR="-I${libX11}/lib -I${libXext}/lib -I${libXpm}/lib"
-    )
-  '';
-
-  preInstall = ''
-    install -d ${placeholder "out"}/bin
-    install -d ${placeholder "out"}/man/man1
-  '';
-
-  installFlags = [ "DESTDIR=${placeholder "out"}" ];
-
-  meta = {
-    description = "Calendar clock with antialiased text";
-    homepage = "https://www.dockapps.net/wmcalclock";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/wmcube.nix b/pkgs/by-name/wi/windowmaker/dockapps/wmcube.nix
deleted file mode 100644
index 5aaa00e23e34..000000000000
--- a/pkgs/by-name/wi/windowmaker/dockapps/wmcube.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib
-, stdenv
-, dockapps-sources
-, libX11
-, libXpm
-, libXext
-, libdockapp
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wmcube";
-
-  inherit (dockapps-sources) version src;
-
-  sourceRoot = "${finalAttrs.src.name}/wmcube/wmcube";
-
-  buildInputs = [
-    libX11
-    libXext
-    libXpm
-    libdockapp
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
-
-  preBuild = ''
-    makeFlagsArray=(
-      CC="${stdenv.cc.targetPrefix}cc"
-      PREFIX="${placeholder "out"}"
-      VERSION="${finalAttrs.version}"
-      LIBDIR="-L${lib.getLib libX11}/lib -L${lib.getLib libXext}/lib \
--L${lib.getLib libXpm}/lib -L${lib.getLib libdockapp}/lib"
-      INCDIR="-I${lib.getDev libX11}/lib -I${lib.getDev libXext}/lib \
--I${lib.getDev libXpm}/lib -I${lib.getDev libdockapp}/lib"
-      LIBS="-lm -lXpm -lXext -lX11 -ldockapp"
-    )
-  '';
-
-  preInstall = ''
-    mkdir -pv $out/{bin,doc/wmcube-${finalAttrs.version},share/wmcube,man/man1}
-  '';
-
-  meta = {
-    description = "System monitor for Windowmaker";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/wmsm-app.nix b/pkgs/by-name/wi/windowmaker/dockapps/wmsm-app.nix
deleted file mode 100644
index 36b555a81dd4..000000000000
--- a/pkgs/by-name/wi/windowmaker/dockapps/wmsm-app.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib
-, stdenv
-, dockapps-sources
-, libX11
-, libXpm
-, libXext
-, libdockapp
-}:
-
-stdenv.mkDerivation  (finalAttrs: {
-  pname = "wmsm.app";
-
-  inherit (dockapps-sources) version src;
-
-  sourceRoot = "${finalAttrs.src.name}/wmsm.app/wmsm";
-
-  buildInputs = [
-    libX11
-    libXext
-    libXpm
-    libdockapp
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace "PREFIX	= /usr/X11R6/bin" "" \
-      --replace "/usr/bin/install" "install"
-  '';
-
-  makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    install -d ${placeholder "out"}/bin
-    runHook postInstall
-  '';
-
-  installFlags = [
-    "PREFIX=${placeholder "out"}/bin"
-  ];
-
-  meta = {
-    description = "System monitor for Windowmaker";
-    homepage = "https://www.dockapps.net/wmsmapp";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix b/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
deleted file mode 100644
index 440c35ce6449..000000000000
--- a/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, libX11
-, libXext
-, libXfixes
-, libXmu
-, libXpm
-, pkg-config
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wmsystemtray";
-  version = "1.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/wmsystemtray/wmsystemtray/wmsystemtray-${finalAttrs.version}.tar.gz";
-    hash = "sha256-jt70NpHp//BxAA4pFmx8GtQgwJVukGgVEGHogcisl+k=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    libX11
-    libXext
-    libXfixes
-    libXmu
-    libXpm
-  ];
-
-  meta = {
-    description = "System tray for Windowmaker";
-    homepage = "http://wmsystemtray.sourceforge.net";
-    license = lib.licenses.gpl2Only;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/wi/windowmaker/package.nix b/pkgs/by-name/wi/windowmaker/package.nix
index 6c39eadeb05b..05984f472185 100644
--- a/pkgs/by-name/wi/windowmaker/package.nix
+++ b/pkgs/by-name/wi/windowmaker/package.nix
@@ -63,10 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-x"
   ];
 
-  passthru = {
-    dockapps = callPackage ./dockapps { };
-  };
-
   meta = {
     homepage = "http://windowmaker.org/";
     description = "NeXTSTEP-like window manager";
