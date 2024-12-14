From: "test" <lunaticare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] fix
Date: Sat, 14 Dec 2024 17:34:15 +0000
Message-ID: <365221.patch.414edc802550@nixpkgs.nixlore.dev>
In-Reply-To: <365221@nixpkgs.nixlore.dev>
References: <365221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365221/commits/414edc8025500f5284794983db3f72b2f16605ee
X-GitHub-Login: lunaticare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg_2_5/default.nix | 144 ++++++++++++++++++++++
 pkgs/tools/security/gnupg_2_5/package.nix | 144 ----------------------
 2 files changed, 144 insertions(+), 144 deletions(-)
 create mode 100644 pkgs/tools/security/gnupg_2_5/default.nix
 delete mode 100644 pkgs/tools/security/gnupg_2_5/package.nix

diff --git a/pkgs/tools/security/gnupg_2_5/default.nix b/pkgs/tools/security/gnupg_2_5/default.nix
new file mode 100644
index 000000000000..849bd1dabe90
--- /dev/null
+++ b/pkgs/tools/security/gnupg_2_5/default.nix
@@ -0,0 +1,144 @@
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
diff --git a/pkgs/tools/security/gnupg_2_5/package.nix b/pkgs/tools/security/gnupg_2_5/package.nix
deleted file mode 100644
index 849bd1dabe90..000000000000
--- a/pkgs/tools/security/gnupg_2_5/package.nix
+++ /dev/null
@@ -1,144 +0,0 @@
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
-
-assert guiSupport -> !enableMinimal;
-let
-  libassuan = libassuan_3;
-
-  pinentry = if stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gtk2;
-
-in
-stdenv.mkDerivation rec {
-  pname = "gnupg_2_5";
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
