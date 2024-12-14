From: "test" <lunaticare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] format
Date: Sat, 14 Dec 2024 17:34:21 +0000
Message-ID: <365221.patch.35ed161b3b81@nixpkgs.nixlore.dev>
In-Reply-To: <365221@nixpkgs.nixlore.dev>
References: <365221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365221/commits/35ed161b3b817ddb1b9986d7ff8f9413ee3b5fba
X-GitHub-Login: lunaticare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnupg_2_5/package.nix         | 161 +++++++++++-------
 pkgs/by-name/li/libassuan_3/package.nix       |  33 +++-
 .../libraries/libgcrypt/default.nix           |  62 ++++---
 3 files changed, 171 insertions(+), 85 deletions(-)

diff --git a/pkgs/by-name/gn/gnupg_2_5/package.nix b/pkgs/by-name/gn/gnupg_2_5/package.nix
index 0f377892bf5f..29cf94f9f88a 100644
--- a/pkgs/by-name/gn/gnupg_2_5/package.nix
+++ b/pkgs/by-name/gn/gnupg_2_5/package.nix
@@ -1,17 +1,42 @@
-{ lib, stdenv, fetchurl, buildPackages, pkg-config, texinfo, gettext
-, libassuan_3, libgcrypt, libgpg-error, libiconv, libksba, npth, adns, bzip2
-, gnutls, libusb1, openldap, readline, sqlite, zlib, enableMinimal ? false
-, withPcsc ? !enableMinimal, pcsclite, guiSupport ? stdenv.hostPlatform.isDarwin
-, pinentry_mac, pinentry-gtk2
-, withTpm2Tss ? !stdenv.hostPlatform.isDarwin && !enableMinimal, tpm2-tss
-, nixosTests }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  buildPackages,
+  pkg-config,
+  texinfo,
+  gettext,
+  libassuan_3,
+  libgcrypt,
+  libgpg-error,
+  libiconv,
+  libksba,
+  npth,
+  adns,
+  bzip2,
+  gnutls,
+  libusb1,
+  openldap,
+  readline,
+  sqlite,
+  zlib,
+  enableMinimal ? false,
+  withPcsc ? !enableMinimal,
+  pcsclite,
+  guiSupport ? stdenv.hostPlatform.isDarwin,
+  pinentry_mac,
+  pinentry-gtk2,
+  withTpm2Tss ? !stdenv.hostPlatform.isDarwin && !enableMinimal,
+  tpm2-tss,
+  nixosTests,
+}:
 
 assert guiSupport -> !enableMinimal;
 let
   libassuan = libassuan_3;
-  pinentry =
-    if stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gtk2;
-in stdenv.mkDerivation rec {
+  pinentry = if stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gtk2;
+in
+stdenv.mkDerivation rec {
   pname = "gnupg";
   version = "2.5.2";
 
@@ -21,9 +46,20 @@ in stdenv.mkDerivation rec {
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [ pkg-config texinfo ];
+  nativeBuildInputs = [
+    pkg-config
+    texinfo
+  ];
   buildInputs =
-    [ gettext libassuan libgcrypt libgpg-error libiconv libksba npth ]
+    [
+      gettext
+      libassuan
+      libgcrypt
+      libgpg-error
+      libiconv
+      libksba
+      npth
+    ]
     ++ lib.optionals (!enableMinimal) [
       adns
       bzip2
@@ -33,57 +69,65 @@ in stdenv.mkDerivation rec {
       readline
       sqlite
       zlib
-    ] ++ lib.optionals withTpm2Tss [ tpm2-tss ];
+    ]
+    ++ lib.optionals withTpm2Tss [ tpm2-tss ];
 
   patches = [
-    ../../../tools/security/gnupg/fix-libusb-include-path.patch
-    ../../../tools/security/gnupg/tests-add-test-cases-for-import-without-uid.patch
-    ../../../tools/security/gnupg/accept-subkeys-with-a-good-revocation-but-no-self-sig.patch
-    ../../../tools/security/gnupg/24-allow-import-of-previously-known-keys-even-without-UI.patch
-    ../../../tools/security/gnupg/24-revert-rfc4880bis-defaults.patch
+    ./fix-libusb-include-path.patch
+    ./tests-add-test-cases-for-import-without-uid.patch
+    ./accept-subkeys-with-a-good-revocation-but-no-self-sig.patch
+    ./24-allow-import-of-previously-known-keys-even-without-UI.patch
+    ./24-revert-rfc4880bis-defaults.patch
   ];
 
-  postPatch = ''
-    sed -i 's,\(hkps\|https\)://keyserver.ubuntu.com,hkps://keys.openpgp.org,g' configure configure.ac doc/dirmngr.texi doc/gnupg.info-1
-  '' + lib.optionalString (stdenv.hostPlatform.isLinux && withPcsc) ''
-    sed -i 's,"libpcsclite\.so[^"]*","${
-      lib.getLib pcsclite
-    }/lib/libpcsclite.so",g' scd/scdaemon.c
-  '';
+  postPatch =
+    ''
+      sed -i 's,\(hkps\|https\)://keyserver.ubuntu.com,hkps://keys.openpgp.org,g' configure configure.ac doc/dirmngr.texi doc/gnupg.info-1
+    ''
+    + lib.optionalString (stdenv.hostPlatform.isLinux && withPcsc) ''
+      sed -i 's,"libpcsclite\.so[^"]*","${lib.getLib pcsclite}/lib/libpcsclite.so",g' scd/scdaemon.c
+    '';
 
-  configureFlags = [
-    "--sysconfdir=/etc"
-    "--with-libgpg-error-prefix=${libgpg-error.dev}"
-    "--with-libgcrypt-prefix=${libgcrypt.dev}"
-    "--with-libassuan-prefix=${libassuan.dev}"
-    "--with-ksba-prefix=${libksba.dev}"
-    "GPGRT_CONFIG=${lib.getDev libgpg-error}/bin/gpgrt-config"
-  ] ++ lib.optional guiSupport
-    "--with-pinentry-pgm=${pinentry}/${pinentry.binaryPath or "bin/pinentry"}"
+  configureFlags =
+    [
+      "--sysconfdir=/etc"
+      "--with-libgpg-error-prefix=${libgpg-error.dev}"
+      "--with-libgcrypt-prefix=${libgcrypt.dev}"
+      "--with-libassuan-prefix=${libassuan.dev}"
+      "--with-ksba-prefix=${libksba.dev}"
+      "GPGRT_CONFIG=${lib.getDev libgpg-error}/bin/gpgrt-config"
+    ]
+    ++ lib.optional guiSupport "--with-pinentry-pgm=${pinentry}/${
+      pinentry.binaryPath or "bin/pinentry"
+    }"
     ++ lib.optional withTpm2Tss "--with-tss=intel"
     ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-ccid-driver";
 
-  postInstall = if enableMinimal then ''
-    rm -r $out/{libexec,sbin,share}
-    for f in $(find $out/bin -type f -not -name gpg)
-    do
-      rm $f
-    done
-  '' else ''
-    # add gpg2 symlink to make sure git does not break when signing commits
-    ln -s $out/bin/gpg $out/bin/gpg2
+  postInstall =
+    if enableMinimal then
+      ''
+        rm -r $out/{libexec,sbin,share}
+        for f in $(find $out/bin -type f -not -name gpg)
+        do
+          rm $f
+        done
+      ''
+    else
+      ''
+        # add gpg2 symlink to make sure git does not break when signing commits
+        ln -s $out/bin/gpg $out/bin/gpg2
 
-    # Make libexec tools available in PATH
-    for f in $out/libexec/; do
-      if [[ "$(basename $f)" == "gpg-wks-client" ]]; then continue; fi
-      ln -s $f $out/bin/$(basename $f)
-    done
+        # Make libexec tools available in PATH
+        for f in $out/libexec/; do
+          if [[ "$(basename $f)" == "gpg-wks-client" ]]; then continue; fi
+          ln -s $f $out/bin/$(basename $f)
+        done
 
-    for f in $out/libexec/; do
-      if [[ "$(basename $f)" == "gpg-wks-client" ]]; then continue; fi
-      ln -s $f $out/bin/$(basename $f)
-    done
-  '';
+        for f in $out/libexec/; do
+          if [[ "$(basename $f)" == "gpg-wks-client" ]]; then continue; fi
+          ln -s $f $out/bin/$(basename $f)
+        done
+      '';
 
   enableParallelBuilding = true;
 
@@ -91,10 +135,8 @@ in stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://gnupg.org";
-    changelog =
-      "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=${pname}.git;a=blob;f=NEWS;hb=refs/tags/${pname}-${version}";
-    description =
-      "Modern release of the GNU Privacy Guard, a GPL OpenPGP implementation";
+    changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=${pname}.git;a=blob;f=NEWS;hb=refs/tags/${pname}-${version}";
+    description = "Modern release of the GNU Privacy Guard, a GPL OpenPGP implementation";
     license = licenses.gpl3Plus;
     longDescription = ''
       The GNU Privacy Guard is the GNU project's complete and free
@@ -107,7 +149,10 @@ in stdenv.mkDerivation rec {
       frontend applications and libraries are available.  Version 2 of GnuPG
       also provides support for S/MIME.
     '';
-    maintainers = with maintainers; [ fpletz sgo ];
+    maintainers = with maintainers; [
+      fpletz
+      sgo
+    ];
     platforms = platforms.all;
     mainProgram = "gpg";
   };
diff --git a/pkgs/by-name/li/libassuan_3/package.nix b/pkgs/by-name/li/libassuan_3/package.nix
index 074544b3e024..8294475f0d53 100644
--- a/pkgs/by-name/li/libassuan_3/package.nix
+++ b/pkgs/by-name/li/libassuan_3/package.nix
@@ -1,5 +1,15 @@
-{ autoreconfHook, fetchgit, lib, stdenv, gettext, npth, libgpg-error
-, buildPackages, gitUpdater, texinfo }:
+{
+  autoreconfHook,
+  fetchgit,
+  lib,
+  stdenv,
+  gettext,
+  npth,
+  libgpg-error,
+  buildPackages,
+  gitUpdater,
+  texinfo,
+}:
 
 stdenv.mkDerivation rec {
   pname = "libassuan";
@@ -12,12 +22,22 @@ stdenv.mkDerivation rec {
     name = "${pname}-${version}";
   };
 
-  outputs = [ "out" "dev" "info" ];
+  outputs = [
+    "out"
+    "dev"
+    "info"
+  ];
   outputBin = "dev"; # libassuan-config
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [ autoreconfHook texinfo ];
-  buildInputs = [ npth gettext ];
+  nativeBuildInputs = [
+    autoreconfHook
+    texinfo
+  ];
+  buildInputs = [
+    npth
+    gettext
+  ];
 
   configureFlags = [
     # Required for cross-compilation.
@@ -51,8 +71,7 @@ stdenv.mkDerivation rec {
       provided.
     '';
     homepage = "https://gnupg.org/software/libassuan/";
-    changelog =
-      "https://dev.gnupg.org/source/libassuan/browse/master/NEWS;libassuan-${version}";
+    changelog = "https://dev.gnupg.org/source/libassuan/browse/master/NEWS;libassuan-${version}";
     license = licenses.lgpl2Plus;
     platforms = platforms.all;
     maintainers = [ ];
diff --git a/pkgs/development/libraries/libgcrypt/default.nix b/pkgs/development/libraries/libgcrypt/default.nix
index 12411cd8604a..5be2aab85b64 100644
--- a/pkgs/development/libraries/libgcrypt/default.nix
+++ b/pkgs/development/libraries/libgcrypt/default.nix
@@ -1,7 +1,17 @@
-{ lib, stdenv, fetchurl, gettext, libgpg-error, enableCapabilities ? false
-, libcap, buildPackages
-# for passthru.tests
-, gnupg, libotr, rsyslog }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gettext,
+  libgpg-error,
+  enableCapabilities ? false,
+  libcap,
+  buildPackages,
+  # for passthru.tests
+  gnupg,
+  libotr,
+  rsyslog,
+}:
 
 assert enableCapabilities -> stdenv.hostPlatform.isLinux;
 
@@ -14,7 +24,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-CRIMmGfOfyCB1qqhd1OGuYwvLyRhNXYarkfYH1hoW5w=";
   };
 
-  outputs = [ "bin" "lib" "dev" "info" "out" ];
+  outputs = [
+    "bin"
+    "lib"
+    "dev"
+    "info"
+    "out"
+  ];
 
   # The CPU Jitter random number generator must not be compiled with
   # optimizations and the optimize -O0 pragma only works for gcc.
@@ -23,24 +39,29 @@ stdenv.mkDerivation rec {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
-  buildInputs = [ libgpg-error ]
+  buildInputs =
+    [ libgpg-error ]
     ++ lib.optional stdenv.hostPlatform.isDarwin gettext
     ++ lib.optional enableCapabilities libcap;
 
   strictDeps = true;
 
-  configureFlags = [ "--with-libgpg-error-prefix=${libgpg-error.dev}" ]
-    ++ lib.optional (stdenv.hostPlatform.isMusl
-      || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64))
-    "--disable-asm" # for darwin see https://dev.gnupg.org/T5157
+  configureFlags =
+    [ "--with-libgpg-error-prefix=${libgpg-error.dev}" ]
+    ++ lib.optional (
+      stdenv.hostPlatform.isMusl || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
+    ) "--disable-asm" # for darwin see https://dev.gnupg.org/T5157
     # Fix undefined reference errors with version script under LLVM.
-    ++ lib.optional (stdenv.cc.bintools.isLLVM
-      && lib.versionAtLeast stdenv.cc.bintools.version "17")
-    "LDFLAGS=-Wl,--undefined-version";
+    ++ lib.optional (
+      stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
+    ) "LDFLAGS=-Wl,--undefined-version";
 
   # Necessary to generate correct assembly when compiling for aarch32 on
   # aarch64
-  configurePlatforms = [ "host" "build" ];
+  configurePlatforms = [
+    "host"
+    "build"
+  ];
 
   postConfigure = ''
     sed -i configure \
@@ -51,16 +72,18 @@ stdenv.mkDerivation rec {
 
   # Make sure libraries are correct for .pc and .la files
   # Also make sure includes are fixed for callers who don't use libgpgcrypt-config
-  postFixup = ''
-    sed -i 's,#include <gpg-error.h>,#include "${libgpg-error.dev}/include/gpg-error.h",g' "$dev/include/gcrypt.h"
-  ''
+  postFixup =
+    ''
+      sed -i 's,#include <gpg-error.h>,#include "${libgpg-error.dev}/include/gpg-error.h",g' "$dev/include/gcrypt.h"
+    ''
     # The `libgcrypt-config` script references $dev and in the $dev output, the
     # stdenv automagically puts the $bin output into propagatedBuildInputs. This
     # would cause a cycle. This is a weird tool anyways, so let's stuff it in $dev
     # instead.
     + ''
       moveToOutput bin/libgcrypt-config $dev
-    '' + lib.optionalString enableCapabilities ''
+    ''
+    + lib.optionalString enableCapabilities ''
       sed -i 's,\(-lcap\),-L${libcap.lib}/lib \1,' $lib/lib/libgcrypt.la
     '';
 
@@ -78,8 +101,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://www.gnu.org/software/libgcrypt/";
-    changelog =
-      "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=${pname}.git;a=blob;f=NEWS;hb=refs/tags/${pname}-${version}";
+    changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=${pname}.git;a=blob;f=NEWS;hb=refs/tags/${pname}-${version}";
     description = "General-purpose cryptographic library";
     license = licenses.lgpl2Plus;
     platforms = platforms.all;
