From: "test" <lunaticare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] fix
Date: Sat, 14 Dec 2024 17:34:18 +0000
Message-ID: <365221.patch.d1d28005c917@nixpkgs.nixlore.dev>
In-Reply-To: <365221@nixpkgs.nixlore.dev>
References: <365221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365221/commits/d1d28005c917f36e222c84f4fc637c89139d1aaa
X-GitHub-Login: lunaticare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnupg_2_5/package.nix         | 132 +++++++-----------
 pkgs/by-name/li/libassuan_3/package.nix       |  27 +---
 .../libraries/libgcrypt/default.nix           |  67 +++------
 3 files changed, 79 insertions(+), 147 deletions(-)

diff --git a/pkgs/by-name/gn/gnupg_2_5/package.nix b/pkgs/by-name/gn/gnupg_2_5/package.nix
index e2b2af32bbe8..1a4e02e550c9 100644
--- a/pkgs/by-name/gn/gnupg_2_5/package.nix
+++ b/pkgs/by-name/gn/gnupg_2_5/package.nix
@@ -1,42 +1,18 @@
-{ lib
-, stdenv
-, fetchurl
-, buildPackages
-, pkg-config
-, texinfo
-, gettext
-, libassuan_3
-, libgcrypt
-, libgpg-error
-, libiconv
-, libksba
-, npth
-, adns
-, bzip2
-, gnutls
-, libusb1
-, openldap
-, readline
-, sqlite
-, zlib
-, enableMinimal ? false
-, withPcsc ? !enableMinimal
-, pcsclite
-, guiSupport ? stdenv.hostPlatform.isDarwin
-, pinentry_mac
-, pinentry-gtk2
-, withTpm2Tss ? !stdenv.hostPlatform.isDarwin && !enableMinimal
-, tpm2-tss
-, nixosTests
-}:
+{ lib, stdenv, fetchurl, buildPackages, pkg-config, texinfo, gettext
+, libassuan_3, libgcrypt, libgpg-error, libiconv, libksba, npth, adns, bzip2
+, gnutls, libusb1, openldap, readline, sqlite, zlib, enableMinimal ? false
+, withPcsc ? !enableMinimal, pcsclite, guiSupport ? stdenv.hostPlatform.isDarwin
+, pinentry_mac, pinentry-gtk2
+, withTpm2Tss ? !stdenv.hostPlatform.isDarwin && !enableMinimal, tpm2-tss
+, nixosTests }:
 
 assert guiSupport -> !enableMinimal;
 let
   libassuan = libassuan_3;
-  pinentry = if stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gtk2;
+  pinentry =
+    if stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gtk2;
   oldPath = "../../../tools/security/gnupg";
-in
-stdenv.mkDerivation rec {
+in stdenv.mkDerivation rec {
   pname = "gnupg";
   version = "2.5.2";
 
@@ -47,24 +23,18 @@ stdenv.mkDerivation rec {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ pkg-config texinfo ];
-  buildInputs = [
-    gettext
-    libassuan
-    libgcrypt
-    libgpg-error
-    libiconv
-    libksba
-    npth
-  ] ++ lib.optionals (!enableMinimal) [
-    adns
-    bzip2
-    gnutls
-    libusb1
-    openldap
-    readline
-    sqlite
-    zlib
-  ] ++ lib.optionals withTpm2Tss [ tpm2-tss ];
+  buildInputs =
+    [ gettext libassuan libgcrypt libgpg-error libiconv libksba npth ]
+    ++ lib.optionals (!enableMinimal) [
+      adns
+      bzip2
+      gnutls
+      libusb1
+      openldap
+      readline
+      sqlite
+      zlib
+    ] ++ lib.optionals withTpm2Tss [ tpm2-tss ];
 
   patches = [
     "${oldPath}/fix-libusb-include-path.patch"
@@ -77,7 +47,9 @@ stdenv.mkDerivation rec {
   postPatch = ''
     sed -i 's,\(hkps\|https\)://keyserver.ubuntu.com,hkps://keys.openpgp.org,g' configure configure.ac doc/dirmngr.texi doc/gnupg.info-1
   '' + lib.optionalString (stdenv.hostPlatform.isLinux && withPcsc) ''
-    sed -i 's,"libpcsclite\.so[^"]*","${lib.getLib pcsclite}/lib/libpcsclite.so",g' scd/scdaemon.c
+    sed -i 's,"libpcsclite\.so[^"]*","${
+      lib.getLib pcsclite
+    }/lib/libpcsclite.so",g' scd/scdaemon.c
   '';
 
   configureFlags = [
@@ -87,34 +59,32 @@ stdenv.mkDerivation rec {
     "--with-libassuan-prefix=${libassuan.dev}"
     "--with-ksba-prefix=${libksba.dev}"
     "GPGRT_CONFIG=${lib.getDev libgpg-error}/bin/gpgrt-config"
-  ]
-  ++ lib.optional guiSupport "--with-pinentry-pgm=${pinentry}/${pinentry.binaryPath or "bin/pinentry"}"
-  ++ lib.optional withTpm2Tss "--with-tss=intel"
-  ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-ccid-driver";
+  ] ++ lib.optional guiSupport
+    "--with-pinentry-pgm=${pinentry}/${pinentry.binaryPath or "bin/pinentry"}"
+    ++ lib.optional withTpm2Tss "--with-tss=intel"
+    ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-ccid-driver";
 
-  postInstall =
-    if enableMinimal
-    then ''
-      rm -r $out/{libexec,sbin,share}
-      for f in $(find $out/bin -type f -not -name gpg)
-      do
-        rm $f
-      done
-    '' else ''
-      # add gpg2 symlink to make sure git does not break when signing commits
-      ln -s $out/bin/gpg $out/bin/gpg2
+  postInstall = if enableMinimal then ''
+    rm -r $out/{libexec,sbin,share}
+    for f in $(find $out/bin -type f -not -name gpg)
+    do
+      rm $f
+    done
+  '' else ''
+    # add gpg2 symlink to make sure git does not break when signing commits
+    ln -s $out/bin/gpg $out/bin/gpg2
 
-      # Make libexec tools available in PATH
-      for f in $out/libexec/; do
-        if [[ "$(basename $f)" == "gpg-wks-client" ]]; then continue; fi
-        ln -s $f $out/bin/$(basename $f)
-      done
+    # Make libexec tools available in PATH
+    for f in $out/libexec/; do
+      if [[ "$(basename $f)" == "gpg-wks-client" ]]; then continue; fi
+      ln -s $f $out/bin/$(basename $f)
+    done
 
-      for f in $out/libexec/; do
-        if [[ "$(basename $f)" == "gpg-wks-client" ]]; then continue; fi
-        ln -s $f $out/bin/$(basename $f)
-      done
-    '';
+    for f in $out/libexec/; do
+      if [[ "$(basename $f)" == "gpg-wks-client" ]]; then continue; fi
+      ln -s $f $out/bin/$(basename $f)
+    done
+  '';
 
   enableParallelBuilding = true;
 
@@ -122,8 +92,10 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://gnupg.org";
-    changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=${pname}.git;a=blob;f=NEWS;hb=refs/tags/${pname}-${version}";
-    description = "Modern release of the GNU Privacy Guard, a GPL OpenPGP implementation";
+    changelog =
+      "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=${pname}.git;a=blob;f=NEWS;hb=refs/tags/${pname}-${version}";
+    description =
+      "Modern release of the GNU Privacy Guard, a GPL OpenPGP implementation";
     license = licenses.gpl3Plus;
     longDescription = ''
       The GNU Privacy Guard is the GNU project's complete and free
diff --git a/pkgs/by-name/li/libassuan_3/package.nix b/pkgs/by-name/li/libassuan_3/package.nix
index 81e67d77b5b0..074544b3e024 100644
--- a/pkgs/by-name/li/libassuan_3/package.nix
+++ b/pkgs/by-name/li/libassuan_3/package.nix
@@ -1,14 +1,5 @@
-{ autoreconfHook
-, fetchgit
-, lib
-, stdenv
-, gettext
-, npth
-, libgpg-error
-, buildPackages
-, gitUpdater
-, texinfo
-}:
+{ autoreconfHook, fetchgit, lib, stdenv, gettext, npth, libgpg-error
+, buildPackages, gitUpdater, texinfo }:
 
 stdenv.mkDerivation rec {
   pname = "libassuan";
@@ -21,18 +12,11 @@ stdenv.mkDerivation rec {
     name = "${pname}-${version}";
   };
 
-  outputs = [
-    "out"
-    "dev"
-    "info"
-  ];
+  outputs = [ "out" "dev" "info" ];
   outputBin = "dev"; # libassuan-config
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [
-    autoreconfHook
-    texinfo
-  ];
+  nativeBuildInputs = [ autoreconfHook texinfo ];
   buildInputs = [ npth gettext ];
 
   configureFlags = [
@@ -67,7 +51,8 @@ stdenv.mkDerivation rec {
       provided.
     '';
     homepage = "https://gnupg.org/software/libassuan/";
-    changelog = "https://dev.gnupg.org/source/libassuan/browse/master/NEWS;libassuan-${version}";
+    changelog =
+      "https://dev.gnupg.org/source/libassuan/browse/master/NEWS;libassuan-${version}";
     license = licenses.lgpl2Plus;
     platforms = platforms.all;
     maintainers = [ ];
diff --git a/pkgs/development/libraries/libgcrypt/default.nix b/pkgs/development/libraries/libgcrypt/default.nix
index 8ce7736ef6c5..12411cd8604a 100644
--- a/pkgs/development/libraries/libgcrypt/default.nix
+++ b/pkgs/development/libraries/libgcrypt/default.nix
@@ -1,16 +1,7 @@
-{ lib
-, stdenv
-, fetchurl
-, gettext
-, libgpg-error
-, enableCapabilities ? false
-, libcap
-, buildPackages
-  # for passthru.tests
-, gnupg
-, libotr
-, rsyslog
-}:
+{ lib, stdenv, fetchurl, gettext, libgpg-error, enableCapabilities ? false
+, libcap, buildPackages
+# for passthru.tests
+, gnupg, libotr, rsyslog }:
 
 assert enableCapabilities -> stdenv.hostPlatform.isLinux;
 
@@ -23,13 +14,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-CRIMmGfOfyCB1qqhd1OGuYwvLyRhNXYarkfYH1hoW5w=";
   };
 
-  outputs = [
-    "bin"
-    "lib"
-    "dev"
-    "info"
-    "out"
-  ];
+  outputs = [ "bin" "lib" "dev" "info" "out" ];
 
   # The CPU Jitter random number generator must not be compiled with
   # optimizations and the optimize -O0 pragma only works for gcc.
@@ -38,31 +23,24 @@ stdenv.mkDerivation rec {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
-  buildInputs =
-    [ libgpg-error ]
+  buildInputs = [ libgpg-error ]
     ++ lib.optional stdenv.hostPlatform.isDarwin gettext
     ++ lib.optional enableCapabilities libcap;
 
   strictDeps = true;
 
-  configureFlags =
-    [ "--with-libgpg-error-prefix=${libgpg-error.dev}" ]
-    ++ lib.optional
-      (
-        stdenv.hostPlatform.isMusl || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
-      ) "--disable-asm" # for darwin see https://dev.gnupg.org/T5157
+  configureFlags = [ "--with-libgpg-error-prefix=${libgpg-error.dev}" ]
+    ++ lib.optional (stdenv.hostPlatform.isMusl
+      || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64))
+    "--disable-asm" # for darwin see https://dev.gnupg.org/T5157
     # Fix undefined reference errors with version script under LLVM.
-    ++ lib.optional
-      (
-        stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
-      ) "LDFLAGS=-Wl,--undefined-version";
+    ++ lib.optional (stdenv.cc.bintools.isLLVM
+      && lib.versionAtLeast stdenv.cc.bintools.version "17")
+    "LDFLAGS=-Wl,--undefined-version";
 
   # Necessary to generate correct assembly when compiling for aarch32 on
   # aarch64
-  configurePlatforms = [
-    "host"
-    "build"
-  ];
+  configurePlatforms = [ "host" "build" ];
 
   postConfigure = ''
     sed -i configure \
@@ -73,18 +51,16 @@ stdenv.mkDerivation rec {
 
   # Make sure libraries are correct for .pc and .la files
   # Also make sure includes are fixed for callers who don't use libgpgcrypt-config
-  postFixup =
-    ''
-      sed -i 's,#include <gpg-error.h>,#include "${libgpg-error.dev}/include/gpg-error.h",g' "$dev/include/gcrypt.h"
-    ''
+  postFixup = ''
+    sed -i 's,#include <gpg-error.h>,#include "${libgpg-error.dev}/include/gpg-error.h",g' "$dev/include/gcrypt.h"
+  ''
     # The `libgcrypt-config` script references $dev and in the $dev output, the
     # stdenv automagically puts the $bin output into propagatedBuildInputs. This
     # would cause a cycle. This is a weird tool anyways, so let's stuff it in $dev
     # instead.
     + ''
       moveToOutput bin/libgcrypt-config $dev
-    ''
-    + lib.optionalString enableCapabilities ''
+    '' + lib.optionalString enableCapabilities ''
       sed -i 's,\(-lcap\),-L${libcap.lib}/lib \1,' $lib/lib/libgcrypt.la
     '';
 
@@ -98,13 +74,12 @@ stdenv.mkDerivation rec {
   doCheck = true;
   enableParallelChecking = true;
 
-  passthru.tests = {
-    inherit gnupg libotr rsyslog;
-  };
+  passthru.tests = { inherit gnupg libotr rsyslog; };
 
   meta = with lib; {
     homepage = "https://www.gnu.org/software/libgcrypt/";
-    changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=${pname}.git;a=blob;f=NEWS;hb=refs/tags/${pname}-${version}";
+    changelog =
+      "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=${pname}.git;a=blob;f=NEWS;hb=refs/tags/${pname}-${version}";
     description = "General-purpose cryptographic library";
     license = licenses.lgpl2Plus;
     platforms = platforms.all;
