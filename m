From: "test" <lunaticare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] cleanup
Date: Sat, 14 Dec 2024 17:34:13 +0000
Message-ID: <365221.patch.e6d6a6d75f0d@nixpkgs.nixlore.dev>
In-Reply-To: <365221@nixpkgs.nixlore.dev>
References: <365221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365221/commits/e6d6a6d75f0dbe2015e7d05fde23f7ee105b4c34
X-GitHub-Login: lunaticare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libassuan/3.0.nix         |  75 -----------
 pkgs/by-name/li/libassuan_3/package.nix   |  75 +++++++++++
 pkgs/tools/security/gnupg/25.nix          | 140 ---------------------
 pkgs/tools/security/gnupg_2_5/package.nix | 146 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |   8 --
 5 files changed, 221 insertions(+), 223 deletions(-)
 delete mode 100644 pkgs/by-name/li/libassuan/3.0.nix
 create mode 100644 pkgs/by-name/li/libassuan_3/package.nix
 delete mode 100644 pkgs/tools/security/gnupg/25.nix
 create mode 100644 pkgs/tools/security/gnupg_2_5/package.nix

diff --git a/pkgs/by-name/li/libassuan/3.0.nix b/pkgs/by-name/li/libassuan/3.0.nix
deleted file mode 100644
index 73dffb6d2d4d..000000000000
--- a/pkgs/by-name/li/libassuan/3.0.nix
+++ /dev/null
@@ -1,75 +0,0 @@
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
-
-stdenv.mkDerivation rec {
-  pname = "libassuan";
-  version = "3.0.1";
-
-  src = fetchgit {
-    url = "git://git.gnupg.org/libassuan.git";
-    rev = "69069bc63e6b1152e34e39bc322132fd4fd7284d";
-    sha256 = "sha256-chCOvSzkkUnO1h/BKzcuNyiDTVcnt63tRJ9e/smDjcQ=";
-    name = "${pname}-${version}";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "info"
-  ];
-  outputBin = "dev"; # libassuan-config
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [
-    autoreconfHook
-    texinfo
-  ];
-  buildInputs = [ npth gettext ];
-
-  configureFlags = [
-    # Required for cross-compilation.
-    "--with-libgpg-error-prefix=${libgpg-error.dev}"
-  ];
-
-  doCheck = true;
-
-  preBuild = ''
-    touch doc/version.texi
-  '';
-
-  # Make sure includes are fixed for callers who don't use libassuan-config
-  postInstall = ''
-    sed -i 's,#include <gpg-error.h>,#include "${libgpg-error.dev}/include/gpg-error.h",g' $dev/include/assuan.h
-  '';
-
-  passthru.updateScript = gitUpdater {
-    url = "https://dev.gnupg.org/source/libassuan.git";
-    rev-prefix = "libassuan-";
-    ignoredVersions = ".*-base";
-  };
-
-  meta = with lib; {
-    description = "IPC library used by GnuPG and related software";
-    mainProgram = "libassuan-config";
-    longDescription = ''
-      Libassuan is a small library implementing the so-called Assuan
-      protocol.  This protocol is used for IPC between most newer
-      GnuPG components.  Both, server and client side functions are
-      provided.
-    '';
-    homepage = "https://gnupg.org/software/libassuan/";
-    changelog = "https://dev.gnupg.org/source/libassuan/browse/master/NEWS;libassuan-${version}";
-    license = licenses.lgpl2Plus;
-    platforms = platforms.all;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/li/libassuan_3/package.nix b/pkgs/by-name/li/libassuan_3/package.nix
new file mode 100644
index 000000000000..f53e43ff72a5
--- /dev/null
+++ b/pkgs/by-name/li/libassuan_3/package.nix
@@ -0,0 +1,75 @@
+{ autoreconfHook
+, fetchgit
+, lib
+, stdenv
+, gettext
+, npth
+, libgpg-error
+, buildPackages
+, gitUpdater
+, texinfo
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libassuan_3";
+  version = "3.0.1";
+
+  src = fetchgit {
+    url = "git://git.gnupg.org/libassuan.git";
+    rev = "69069bc63e6b1152e34e39bc322132fd4fd7284d";
+    sha256 = "sha256-chCOvSzkkUnO1h/BKzcuNyiDTVcnt63tRJ9e/smDjcQ=";
+    name = "${pname}-${version}";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "info"
+  ];
+  outputBin = "dev"; # libassuan-config
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [
+    autoreconfHook
+    texinfo
+  ];
+  buildInputs = [ npth gettext ];
+
+  configureFlags = [
+    # Required for cross-compilation.
+    "--with-libgpg-error-prefix=${libgpg-error.dev}"
+  ];
+
+  doCheck = true;
+
+  preBuild = ''
+    touch doc/version.texi
+  '';
+
+  # Make sure includes are fixed for callers who don't use libassuan-config
+  postInstall = ''
+    sed -i 's,#include <gpg-error.h>,#include "${libgpg-error.dev}/include/gpg-error.h",g' $dev/include/assuan.h
+  '';
+
+  passthru.updateScript = gitUpdater {
+    url = "https://dev.gnupg.org/source/libassuan.git";
+    rev-prefix = "libassuan-";
+    ignoredVersions = ".*-base";
+  };
+
+  meta = with lib; {
+    description = "IPC library used by GnuPG and related software";
+    mainProgram = "libassuan-config";
+    longDescription = ''
+      Libassuan is a small library implementing the so-called Assuan
+      protocol.  This protocol is used for IPC between most newer
+      GnuPG components.  Both, server and client side functions are
+      provided.
+    '';
+    homepage = "https://gnupg.org/software/libassuan/";
+    changelog = "https://dev.gnupg.org/source/libassuan/browse/master/NEWS;libassuan-${version}";
+    license = licenses.lgpl2Plus;
+    platforms = platforms.all;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/tools/security/gnupg/25.nix b/pkgs/tools/security/gnupg/25.nix
deleted file mode 100644
index 5b2d0199d1de..000000000000
--- a/pkgs/tools/security/gnupg/25.nix
+++ /dev/null
@@ -1,140 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, buildPackages
-, pkg-config
-, texinfo
-, gettext
-, libassuan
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
-, pinentry
-, withTpm2Tss ? !stdenv.hostPlatform.isDarwin && !enableMinimal
-, tpm2-tss
-, nixosTests
-}:
-
-assert guiSupport -> !enableMinimal;
-
-stdenv.mkDerivation rec {
-  pname = "gnupg";
-  version = "2.5.2";
-
-  src = fetchurl {
-    url = "mirror://gnupg/gnupg/${pname}-${version}.tar.bz2";
-    hash = "sha256-f0BMzGpYST/twV+u9Z866RSDHP+GaiPwv51mz90P6ik=";
-  };
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [ pkg-config texinfo ];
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
-
-  patches = [
-    ./fix-libusb-include-path.patch
-    ./tests-add-test-cases-for-import-without-uid.patch
-    ./accept-subkeys-with-a-good-revocation-but-no-self-sig.patch
-    ./24-allow-import-of-previously-known-keys-even-without-UI.patch
-    ./24-revert-rfc4880bis-defaults.patch
-    # Patch for DoS vuln from https://seclists.org/oss-sec/2022/q3/27
-    # ./v3-0001-Disallow-compressed-signatures-and-certificates.patch
-  ];
-
-  postPatch = ''
-    sed -i 's,\(hkps\|https\)://keyserver.ubuntu.com,hkps://keys.openpgp.org,g' configure configure.ac doc/dirmngr.texi doc/gnupg.info-1
-  '' + lib.optionalString (stdenv.hostPlatform.isLinux && withPcsc) ''
-    sed -i 's,"libpcsclite\.so[^"]*","${lib.getLib pcsclite}/lib/libpcsclite.so",g' scd/scdaemon.c
-  '';
-
-  configureFlags = [
-    "--sysconfdir=/etc"
-    "--with-libgpg-error-prefix=${libgpg-error.dev}"
-    "--with-libgcrypt-prefix=${libgcrypt.dev}"
-    "--with-libassuan-prefix=${libassuan.dev}"
-    "--with-ksba-prefix=${libksba.dev}"
-    "GPGRT_CONFIG=${lib.getDev libgpg-error}/bin/gpgrt-config"
-  ]
-  ++ lib.optional guiSupport "--with-pinentry-pgm=${pinentry}/${pinentry.binaryPath or "bin/pinentry"}"
-  ++ lib.optional withTpm2Tss "--with-tss=intel"
-  ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-ccid-driver";
-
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
-
-      # Make libexec tools available in PATH
-      for f in $out/libexec/; do
-        if [[ "$(basename $f)" == "gpg-wks-client" ]]; then continue; fi
-        ln -s $f $out/bin/$(basename $f)
-      done
-
-      for f in $out/libexec/; do
-        if [[ "$(basename $f)" == "gpg-wks-client" ]]; then continue; fi
-        ln -s $f $out/bin/$(basename $f)
-      done
-    '';
-
-  enableParallelBuilding = true;
-
-  passthru.tests = nixosTests.gnupg;
-
-  meta = with lib; {
-    homepage = "https://gnupg.org";
-    changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=${pname}.git;a=blob;f=NEWS;hb=refs/tags/${pname}-${version}";
-    description = "Modern release of the GNU Privacy Guard, a GPL OpenPGP implementation";
-    license = licenses.gpl3Plus;
-    longDescription = ''
-      The GNU Privacy Guard is the GNU project's complete and free
-      implementation of the OpenPGP standard as defined by RFC4880.  GnuPG
-      "modern" (2.1) is the latest development with a lot of new features.
-      GnuPG allows to encrypt and sign your data and communication, features a
-      versatile key management system as well as access modules for all kind of
-      public key directories.  GnuPG, also known as GPG, is a command line tool
-      with features for easy integration with other applications.  A wealth of
-      frontend applications and libraries are available.  Version 2 of GnuPG
-      also provides support for S/MIME.
-    '';
-    maintainers = with maintainers; [ fpletz sgo ];
-    platforms = platforms.all;
-    mainProgram = "gpg";
-  };
-}
diff --git a/pkgs/tools/security/gnupg_2_5/package.nix b/pkgs/tools/security/gnupg_2_5/package.nix
new file mode 100644
index 000000000000..296831643de5
--- /dev/null
+++ b/pkgs/tools/security/gnupg_2_5/package.nix
@@ -0,0 +1,146 @@
+{ lib
+, stdenv
+, fetchurl
+, buildPackages
+, pkg-config
+, texinfo
+, gettext
+, libassuan_3
+, libgcrypt
+, libgpg-error
+, libiconv
+, libksba
+, npth
+, adns
+, bzip2
+, gnutls
+, libusb1
+, openldap
+, readline
+, sqlite
+, zlib
+, enableMinimal ? false
+, withPcsc ? !enableMinimal
+, pcsclite
+, guiSupport ? stdenv.hostPlatform.isDarwin
+, pinentry_mac
+, pinentry-gtk2
+, withTpm2Tss ? !stdenv.hostPlatform.isDarwin && !enableMinimal
+, tpm2-tss
+, nixosTests
+}:
+
+assert guiSupport -> !enableMinimal;
+let
+  libassuan = libassuan_3;
+
+  pinentry = if stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gtk2;
+
+in
+stdenv.mkDerivation rec {
+  pname = "gnupg_2_5";
+  version = "2.5.2";
+
+  src = fetchurl {
+    url = "mirror://gnupg/gnupg/${pname}-${version}.tar.bz2";
+    hash = "sha256-f0BMzGpYST/twV+u9Z866RSDHP+GaiPwv51mz90P6ik=";
+  };
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [ pkg-config texinfo ];
+  buildInputs = [
+    gettext
+    libassuan
+    libgcrypt
+    libgpg-error
+    libiconv
+    libksba
+    npth
+  ] ++ lib.optionals (!enableMinimal) [
+    adns
+    bzip2
+    gnutls
+    libusb1
+    openldap
+    readline
+    sqlite
+    zlib
+  ] ++ lib.optionals withTpm2Tss [ tpm2-tss ];
+
+  patches = [
+    ./fix-libusb-include-path.patch
+    ./tests-add-test-cases-for-import-without-uid.patch
+    ./accept-subkeys-with-a-good-revocation-but-no-self-sig.patch
+    ./24-allow-import-of-previously-known-keys-even-without-UI.patch
+    ./24-revert-rfc4880bis-defaults.patch
+    # Patch for DoS vuln from https://seclists.org/oss-sec/2022/q3/27
+    # ./v3-0001-Disallow-compressed-signatures-and-certificates.patch
+  ];
+
+  postPatch = ''
+    sed -i 's,\(hkps\|https\)://keyserver.ubuntu.com,hkps://keys.openpgp.org,g' configure configure.ac doc/dirmngr.texi doc/gnupg.info-1
+  '' + lib.optionalString (stdenv.hostPlatform.isLinux && withPcsc) ''
+    sed -i 's,"libpcsclite\.so[^"]*","${lib.getLib pcsclite}/lib/libpcsclite.so",g' scd/scdaemon.c
+  '';
+
+  configureFlags = [
+    "--sysconfdir=/etc"
+    "--with-libgpg-error-prefix=${libgpg-error.dev}"
+    "--with-libgcrypt-prefix=${libgcrypt.dev}"
+    "--with-libassuan-prefix=${libassuan.dev}"
+    "--with-ksba-prefix=${libksba.dev}"
+    "GPGRT_CONFIG=${lib.getDev libgpg-error}/bin/gpgrt-config"
+  ]
+  ++ lib.optional guiSupport "--with-pinentry-pgm=${pinentry}/${pinentry.binaryPath or "bin/pinentry"}"
+  ++ lib.optional withTpm2Tss "--with-tss=intel"
+  ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-ccid-driver";
+
+  postInstall =
+    if enableMinimal
+    then ''
+      rm -r $out/{libexec,sbin,share}
+      for f in $(find $out/bin -type f -not -name gpg)
+      do
+        rm $f
+      done
+    '' else ''
+      # add gpg2 symlink to make sure git does not break when signing commits
+      ln -s $out/bin/gpg $out/bin/gpg2
+
+      # Make libexec tools available in PATH
+      for f in $out/libexec/; do
+        if [[ "$(basename $f)" == "gpg-wks-client" ]]; then continue; fi
+        ln -s $f $out/bin/$(basename $f)
+      done
+
+      for f in $out/libexec/; do
+        if [[ "$(basename $f)" == "gpg-wks-client" ]]; then continue; fi
+        ln -s $f $out/bin/$(basename $f)
+      done
+    '';
+
+  enableParallelBuilding = true;
+
+  passthru.tests = nixosTests.gnupg;
+
+  meta = with lib; {
+    homepage = "https://gnupg.org";
+    changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=${pname}.git;a=blob;f=NEWS;hb=refs/tags/${pname}-${version}";
+    description = "Modern release of the GNU Privacy Guard, a GPL OpenPGP implementation";
+    license = licenses.gpl3Plus;
+    longDescription = ''
+      The GNU Privacy Guard is the GNU project's complete and free
+      implementation of the OpenPGP standard as defined by RFC4880.  GnuPG
+      "modern" (2.1) is the latest development with a lot of new features.
+      GnuPG allows to encrypt and sign your data and communication, features a
+      versatile key management system as well as access modules for all kind of
+      public key directories.  GnuPG, also known as GPG, is a command line tool
+      with features for easy integration with other applications.  A wealth of
+      frontend applications and libraries are available.  Version 2 of GnuPG
+      also provides support for S/MIME.
+    '';
+    maintainers = with maintainers; [ fpletz sgo ];
+    platforms = platforms.all;
+    mainProgram = "gpg";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b871a4f7580..26b3134c0623 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3549,14 +3549,6 @@ with pkgs;
   gnupg24 = callPackage ../tools/security/gnupg/24.nix {
     pinentry = if stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gtk2;
   };
-
-    libassuan_3_0 = callPackage ../by-name/li/libassuan/3.0.nix { };
-
-  gnupg25 = callPackage ../tools/security/gnupg/25.nix {
-    libassuan = libassuan_3_0;
-    pinentry = if stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gtk2;
-  };
-
   gnupg = gnupg24;
 
   gnuplot = libsForQt5.callPackage ../tools/graphics/gnuplot {
