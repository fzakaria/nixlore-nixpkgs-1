From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyrus-sasl: rename from cyrus_sasl
Date: Mon, 25 Nov 2024 01:45:08 +0000
Message-ID: <358861.patch.de287479892f@nixpkgs.nixlore.dev>
In-Reply-To: <358861@nixpkgs.nixlore.dev>
References: <358861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358861/commits/de287479892ff103ad59f2fb6cd71ef41edef518
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/saslauthd.nix   |  2 +-
 nixos/tests/cyrus-imap.nix                    |  2 +-
 .../kde/kdepim-runtime/default.nix            |  4 +-
 pkgs/applications/kde/kimap.nix               |  4 +-
 pkgs/applications/kde/kldap.nix               |  4 +-
 pkgs/applications/kde/kmailtransport.nix      |  4 +-
 pkgs/applications/kde/ksmtp/default.nix       |  4 +-
 pkgs/applications/kde/libkgapi.nix            |  4 +-
 .../networking/cluster/hadoop/default.nix     |  4 +-
 .../instant-messengers/pidgin/default.nix     |  4 +-
 .../mailreaders/neomutt/default.nix           |  4 +-
 pkgs/applications/networking/znc/default.nix  |  4 +-
 pkgs/by-name/_3/_389-ds-base/package.nix      |  4 +-
 pkgs/by-name/ad/adcli/package.nix             |  4 +-
 .../metadata/disallowed-packages.json         |  2 +-
 pkgs/by-name/ap/aprutil/package.nix           |  4 +-
 pkgs/by-name/ar/argus-clients/package.nix     |  4 +-
 pkgs/by-name/ar/argus/package.nix             |  4 +-
 pkgs/by-name/au/autofs5/package.nix           |  4 +-
 pkgs/by-name/cy/cyrus-imapd/package.nix       |  6 +-
 .../by-name/cy/cyrus-sasl-xoauth2/package.nix |  4 +-
 .../cyrus-sasl-ac-try-run-fix.patch           | 13 ++++
 pkgs/by-name/cy/cyrus-sasl/package.nix        | 66 +++++++++++++++++++
 .../cyrus-sasl-ac-try-run-fix.patch           | 13 ----
 pkgs/by-name/cy/cyrus_sasl/package.nix        | 66 -------------------
 pkgs/by-name/da/dante/package.nix             |  4 +-
 pkgs/by-name/gn/gnome-boxes/package.nix       |  4 +-
 pkgs/by-name/gt/gtk-vnc/package.nix           |  4 +-
 pkgs/by-name/in/insulator2/package.nix        |  4 +-
 pkgs/by-name/ld/ldapvi/package.nix            |  4 +-
 pkgs/by-name/li/libmemcached/package.nix      |  4 +-
 pkgs/by-name/li/lighttpd/package.nix          |  4 +-
 pkgs/by-name/me/memcached/package.nix         |  4 +-
 pkgs/by-name/mu/mutt/package.nix              |  4 +-
 pkgs/by-name/nf/nfs-utils/package.nix         |  4 +-
 pkgs/by-name/nm/nmh/package.nix               |  4 +-
 pkgs/by-name/op/openldap/package.nix          |  4 +-
 pkgs/by-name/sp/spice-gtk/package.nix         |  4 +-
 pkgs/by-name/sp/spice/package.nix             |  4 +-
 pkgs/by-name/sq/squid/package.nix             |  4 +-
 pkgs/by-name/st/stratovirt/package.nix        |  4 +-
 pkgs/by-name/wl/wlvncc/package.nix            |  4 +-
 .../haskell-modules/configuration-nix.nix     |  2 +-
 .../libraries/mailcore2/default.nix           |  4 +-
 pkgs/development/libraries/mongoc/default.nix |  4 +-
 .../libraries/mongocxx/default.nix            |  4 +-
 pkgs/development/lua-modules/overrides.nix    |  1 -
 .../php-packages/memcached/default.nix        |  4 +-
 .../php-packages/mongodb/default.nix          |  4 +-
 .../python-modules/bonsai/default.nix         |  4 +-
 .../python-modules/bytewax/default.nix        |  4 +-
 .../python-modules/pylibmc/default.nix        |  4 +-
 .../python-modules/python-ldap/default.nix    |  4 +-
 pkgs/development/r-modules/default.nix        |  4 +-
 pkgs/development/tools/mysql-shell/8.nix      |  4 +-
 .../tools/mysql-shell/innovation.nix          |  4 +-
 pkgs/kde/gear/kdepim-runtime/default.nix      |  6 +-
 pkgs/kde/gear/kimap/default.nix               |  4 +-
 pkgs/kde/gear/kldap/default.nix               |  4 +-
 pkgs/kde/gear/ksmtp/default.nix               |  4 +-
 pkgs/kde/gear/libkgapi/default.nix            |  4 +-
 pkgs/kde/gear/libksieve/default.nix           |  4 +-
 pkgs/os-specific/linux/sssd/default.nix       |  4 +-
 pkgs/servers/mail/dovecot/default.nix         |  4 +-
 pkgs/servers/mail/postfix/default.nix         |  6 +-
 pkgs/servers/sql/percona-server/8_0.nix       |  4 +-
 pkgs/servers/sql/percona-server/8_4.nix       |  4 +-
 pkgs/stdenv/darwin/default.nix                |  2 +-
 .../backup/percona-xtrabackup/generic.nix     |  4 +-
 pkgs/tools/networking/isync/default.nix       |  6 +-
 pkgs/tools/system/collectd/plugins.nix        |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  8 +--
 pkgs/top-level/php-packages.nix               |  6 +-
 pkgs/top-level/python-packages.nix            |  2 +-
 75 files changed, 219 insertions(+), 219 deletions(-)
 create mode 100644 pkgs/by-name/cy/cyrus-sasl/cyrus-sasl-ac-try-run-fix.patch
 create mode 100644 pkgs/by-name/cy/cyrus-sasl/package.nix
 delete mode 100644 pkgs/by-name/cy/cyrus_sasl/cyrus-sasl-ac-try-run-fix.patch
 delete mode 100644 pkgs/by-name/cy/cyrus_sasl/package.nix

diff --git a/nixos/modules/services/system/saslauthd.nix b/nixos/modules/services/system/saslauthd.nix
index 0c198792b1e7..3b7b690d7c33 100644
--- a/nixos/modules/services/system/saslauthd.nix
+++ b/nixos/modules/services/system/saslauthd.nix
@@ -18,7 +18,7 @@ in
 
       enable = mkEnableOption "saslauthd, the Cyrus SASL authentication daemon";
 
-      package = mkPackageOption pkgs [ "cyrus_sasl" "bin" ] { };
+      package = mkPackageOption pkgs [ "cyrus-sasl" "bin" ] { };
 
       mechanism = mkOption {
         type = types.str;
diff --git a/nixos/tests/cyrus-imap.nix b/nixos/tests/cyrus-imap.nix
index 36145ed4748e..f6cf595818a6 100644
--- a/nixos/tests/cyrus-imap.nix
+++ b/nixos/tests/cyrus-imap.nix
@@ -110,7 +110,7 @@
     machine.wait_for_open_port(80)
     machine.wait_for_open_port(143)
 
-    machine.succeed("echo 'secret' | ${lib.getExe' pkgs.cyrus_sasl.bin "saslpasswd2"} -p -c cyrus")
+    machine.succeed("echo 'secret' | ${lib.getExe' pkgs.cyrus-sasl.bin "saslpasswd2"} -p -c cyrus")
     machine.succeed("chown cyrus /etc/sasldb2")
 
     machine.succeed("sudo -ucyrus curl --fail --max-time 10 imap://cyrus:secret@localhost:143")
diff --git a/pkgs/applications/kde/kdepim-runtime/default.nix b/pkgs/applications/kde/kdepim-runtime/default.nix
index b5158bfd1549..df6187816530 100644
--- a/pkgs/applications/kde/kdepim-runtime/default.nix
+++ b/pkgs/applications/kde/kdepim-runtime/default.nix
@@ -3,7 +3,7 @@
   extra-cmake-modules, kdoctools,
   shared-mime-info,
   akonadi, akonadi-calendar, akonadi-contacts, akonadi-mime, akonadi-notes,
-  cyrus_sasl, kholidays, kcalutils, kcontacts, kdav, kidentitymanagement,
+  cyrus-sasl, kholidays, kcalutils, kcontacts, kdav, kidentitymanagement,
   kimap, kldap, kmailtransport, kmbox, kmime, knotifications, knotifyconfig,
   pimcommon, libkgapi, libsecret,
   qca-qt5, qtkeychain, qtnetworkauth, qtspeech, qtwebengine, qtxmlpatterns,
@@ -24,6 +24,6 @@ mkDerivation {
     qca-qt5 qtkeychain qtnetworkauth qtspeech qtxmlpatterns
   ];
   qtWrapperArgs = [
-    "--prefix SASL_PATH : ${lib.makeSearchPath "lib/sasl2" [ cyrus_sasl.out libkgapi ]}"
+    "--prefix SASL_PATH : ${lib.makeSearchPath "lib/sasl2" [ cyrus-sasl.out libkgapi ]}"
   ];
 }
diff --git a/pkgs/applications/kde/kimap.nix b/pkgs/applications/kde/kimap.nix
index b910328c2cad..44228f02805e 100644
--- a/pkgs/applications/kde/kimap.nix
+++ b/pkgs/applications/kde/kimap.nix
@@ -1,7 +1,7 @@
 {
   mkDerivation, lib, kdepimTeam,
   extra-cmake-modules, kdoctools,
-  cyrus_sasl, kcoreaddons, ki18n, kio, kmime, kitemmodels
+  cyrus-sasl, kcoreaddons, ki18n, kio, kmime, kitemmodels
 }:
 
 mkDerivation {
@@ -12,7 +12,7 @@ mkDerivation {
   };
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [ ki18n kio ];
-  propagatedBuildInputs = [ cyrus_sasl kcoreaddons kmime kitemmodels ];
+  propagatedBuildInputs = [ cyrus-sasl kcoreaddons kmime kitemmodels ];
   outputs = [ "out" "dev" ];
   postInstall = ''
     # added as an include directory by cmake files and fails to compile if it's missing
diff --git a/pkgs/applications/kde/kldap.nix b/pkgs/applications/kde/kldap.nix
index b7c7777a9a5e..2aae726bb5c5 100644
--- a/pkgs/applications/kde/kldap.nix
+++ b/pkgs/applications/kde/kldap.nix
@@ -1,7 +1,7 @@
 {
   mkDerivation, lib, kdepimTeam,
   extra-cmake-modules, kdoctools,
-  cyrus_sasl, ki18n, kio, kmbox, libsecret, openldap, qtkeychain
+  cyrus-sasl, ki18n, kio, kmbox, libsecret, openldap, qtkeychain
 }:
 
 mkDerivation {
@@ -12,7 +12,7 @@ mkDerivation {
   };
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [ ki18n kio kmbox libsecret qtkeychain ];
-  propagatedBuildInputs = [ cyrus_sasl openldap ];
+  propagatedBuildInputs = [ cyrus-sasl openldap ];
   outputs = [ "out" "dev" ];
   postInstall = ''
     # added as an include directory by cmake files and fails to compile if it's missing
diff --git a/pkgs/applications/kde/kmailtransport.nix b/pkgs/applications/kde/kmailtransport.nix
index ab6700144a81..cddd379efdb6 100644
--- a/pkgs/applications/kde/kmailtransport.nix
+++ b/pkgs/applications/kde/kmailtransport.nix
@@ -1,7 +1,7 @@
 {
   mkDerivation, lib, kdepimTeam,
   extra-cmake-modules, kdoctools,
-  akonadi, akonadi-mime, cyrus_sasl, kcmutils,
+  akonadi, akonadi-mime, cyrus-sasl, kcmutils,
   ki18n, kio, kmime, kwallet, ksmtp, libkgapi,
   kcalendarcore, kcontacts, qtkeychain, libsecret
 }:
@@ -17,7 +17,7 @@ mkDerivation {
     akonadi kcmutils ki18n kio ksmtp libkgapi kcalendarcore kcontacts
     qtkeychain libsecret
   ];
-  propagatedBuildInputs = [ akonadi-mime cyrus_sasl kmime kwallet ];
+  propagatedBuildInputs = [ akonadi-mime cyrus-sasl kmime kwallet ];
   outputs = [ "out" "dev" ];
   postInstall = ''
     # added as an include directory by cmake files and fails to compile if it's missing
diff --git a/pkgs/applications/kde/ksmtp/default.nix b/pkgs/applications/kde/ksmtp/default.nix
index 591426e141e0..fdc35b9bd2bd 100644
--- a/pkgs/applications/kde/ksmtp/default.nix
+++ b/pkgs/applications/kde/ksmtp/default.nix
@@ -1,7 +1,7 @@
 {
   mkDerivation, lib, kdepimTeam,
   extra-cmake-modules, kdoctools,
-  kcoreaddons, kio, kmime, cyrus_sasl
+  kcoreaddons, kio, kmime, cyrus-sasl
 }:
 
 mkDerivation {
@@ -12,7 +12,7 @@ mkDerivation {
   };
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [ kcoreaddons kio kmime ];
-  propagatedBuildInputs = [ cyrus_sasl ];
+  propagatedBuildInputs = [ cyrus-sasl ];
   postInstall = ''
     # added as an include directory by cmake files and fails to compile if it's missing
     mkdir -p "$out/include/KF5"
diff --git a/pkgs/applications/kde/libkgapi.nix b/pkgs/applications/kde/libkgapi.nix
index d5e34aa5024f..e80c7b944710 100644
--- a/pkgs/applications/kde/libkgapi.nix
+++ b/pkgs/applications/kde/libkgapi.nix
@@ -2,7 +2,7 @@
   mkDerivation, lib, kdepimTeam,
   extra-cmake-modules, kdoctools,
   qtwebengine, kio, kcalendarcore, kcontacts,
-  cyrus_sasl
+  cyrus-sasl
 }:
 
 mkDerivation {
@@ -12,5 +12,5 @@ mkDerivation {
     maintainers = kdepimTeam;
   };
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
-  buildInputs = [ qtwebengine kio kcalendarcore kcontacts cyrus_sasl ];
+  buildInputs = [ qtwebengine kio kcalendarcore kcontacts cyrus-sasl ];
 }
diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
index 1fdcbd5e5649..3fd892843409 100644
--- a/pkgs/applications/networking/cluster/hadoop/default.nix
+++ b/pkgs/applications/networking/cluster/hadoop/default.nix
@@ -9,7 +9,7 @@
 , coreutils
 , which
 , bzip2
-, cyrus_sasl
+, cyrus-sasl
 , protobuf
 , snappy
 , zlib
@@ -56,7 +56,7 @@ let
         done
 
         # these libraries are loaded at runtime by the JVM
-        ln -s ${lib.getLib cyrus_sasl}/lib/libsasl2.so $out/lib/native/libsasl2.so.2
+        ln -s ${lib.getLib cyrus-sasl}/lib/libsasl2.so $out/lib/native/libsasl2.so.2
         ln -s ${lib.getLib openssl}/lib/libcrypto.so $out/lib/native/
         ln -s ${lib.getLib zlib}/lib/libz.so.1 $out/lib/native/
         ln -s ${lib.getLib zstd}/lib/libzstd.so.1 $out/lib/native/
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
index e999c27cfb09..12ef26a61664 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
@@ -34,7 +34,7 @@
 , plugins        ? []
 , withOpenssl    ? false, openssl
 , withGnutls     ? false , gnutls
-, withCyrus_sasl ? true, cyrus_sasl
+, withCyrus_sasl ? true, cyrus-sasl
 , pidginPackages
 }:
 
@@ -59,7 +59,7 @@ let
     in [
       aspell
       avahi
-      cyrus_sasl
+      cyrus-sasl
       dbus
       dbus-glib
       gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good
diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
index a34b8f8f6ca7..8d6ffd63a146 100644
--- a/pkgs/applications/networking/mailreaders/neomutt/default.nix
+++ b/pkgs/applications/networking/mailreaders/neomutt/default.nix
@@ -8,7 +8,7 @@
   which,
   ncurses,
   perl,
-  cyrus_sasl,
+  cyrus-sasl,
   gss,
   gpgme,
   libkrb5,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    cyrus_sasl
+    cyrus-sasl
     gss
     gpgme
     libkrb5
diff --git a/pkgs/applications/networking/znc/default.nix b/pkgs/applications/networking/znc/default.nix
index 60fdf00a2b3e..820737566050 100644
--- a/pkgs/applications/networking/znc/default.nix
+++ b/pkgs/applications/networking/znc/default.nix
@@ -2,7 +2,7 @@
 , withPerl ? false, perl
 , withPython ? false, python3
 , withTcl ? false, tcl
-, withCyrus ? true, cyrus_sasl
+, withCyrus ? true, cyrus-sasl
 , withUnicode ? true, icu
 , withZlib ? true, zlib
 , withIPv6 ? true
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional withPerl perl
     ++ lib.optional withPython python3
     ++ lib.optional withTcl tcl
-    ++ lib.optional withCyrus cyrus_sasl
+    ++ lib.optional withCyrus cyrus-sasl
     ++ lib.optional withUnicode icu
     ++ lib.optional withZlib zlib;
 
diff --git a/pkgs/by-name/_3/_389-ds-base/package.nix b/pkgs/by-name/_3/_389-ds-base/package.nix
index 062714febed1..eb45d0326f79 100644
--- a/pkgs/by-name/_3/_389-ds-base/package.nix
+++ b/pkgs/by-name/_3/_389-ds-base/package.nix
@@ -19,7 +19,7 @@
   withOpenldap ? true,
   db,
   withBdb ? true,
-  cyrus_sasl,
+  cyrus-sasl,
   icu,
   net-snmp,
   withNetSnmp ? true,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxcrypt
       nspr
       nss
-      cyrus_sasl
+      cyrus-sasl
       icu
       krb5
       pcre2
diff --git a/pkgs/by-name/ad/adcli/package.nix b/pkgs/by-name/ad/adcli/package.nix
index 6ca3445c88a4..29ab825d4a12 100644
--- a/pkgs/by-name/ad/adcli/package.nix
+++ b/pkgs/by-name/ad/adcli/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   autoreconfHook,
-  cyrus_sasl,
+  cyrus-sasl,
   docbook_xml_dtd_43,
   docbook_xsl,
   fetchFromGitLab,
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    cyrus_sasl
+    cyrus-sasl
     libkrb5
     libxslt
     openldap
diff --git a/pkgs/by-name/ap/apple-sdk/metadata/disallowed-packages.json b/pkgs/by-name/ap/apple-sdk/metadata/disallowed-packages.json
index 2b31160e0073..b84e3d40c1da 100644
--- a/pkgs/by-name/ap/apple-sdk/metadata/disallowed-packages.json
+++ b/pkgs/by-name/ap/apple-sdk/metadata/disallowed-packages.json
@@ -61,7 +61,7 @@
     ]
   },
   {
-    "package": "cyrus_sasl",
+    "package": "cyrus-sasl",
     "headers": [
       "sasl"
     ],
diff --git a/pkgs/by-name/ap/aprutil/package.nix b/pkgs/by-name/ap/aprutil/package.nix
index ea7c9cf8c168..bf32048f6ff6 100644
--- a/pkgs/by-name/ap/aprutil/package.nix
+++ b/pkgs/by-name/ap/aprutil/package.nix
@@ -3,7 +3,7 @@
 , bdbSupport ? true, db
 , ldapSupport ? !stdenv.hostPlatform.isCygwin, openldap
 , libiconv, libxcrypt
-, cyrus_sasl, autoreconfHook
+, cyrus-sasl, autoreconfHook
 }:
 
 assert sslSupport -> openssl != null;
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional sslSupport openssl
     ++ lib.optional bdbSupport db
     ++ lib.optional ldapSupport openldap
-    ++ lib.optional stdenv.hostPlatform.isFreeBSD cyrus_sasl;
+    ++ lib.optional stdenv.hostPlatform.isFreeBSD cyrus-sasl;
 
   postInstall = ''
     for f in $out/lib/*.la $out/lib/apr-util-1/*.la $dev/bin/apu-1-config; do
diff --git a/pkgs/by-name/ar/argus-clients/package.nix b/pkgs/by-name/ar/argus-clients/package.nix
index a7c56226af82..6e8f997bf743 100644
--- a/pkgs/by-name/ar/argus-clients/package.nix
+++ b/pkgs/by-name/ar/argus-clients/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, libpcap, bison, flex, cyrus_sasl, tcp_wrappers, pkg-config, perl, libtirpc, libnsl }:
+{ lib, stdenv, fetchurl, libpcap, bison, flex, cyrus-sasl, tcp_wrappers, pkg-config, perl, libtirpc, libnsl }:
 
 stdenv.mkDerivation rec {
   pname = "argus-clients";
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--with-perl=${perl}/bin/perl" ];
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libpcap bison cyrus_sasl tcp_wrappers flex libnsl ];
+  buildInputs = [ libpcap bison cyrus-sasl tcp_wrappers flex libnsl ];
 
   meta = with lib; {
     description = "Clients for ARGUS";
diff --git a/pkgs/by-name/ar/argus/package.nix b/pkgs/by-name/ar/argus/package.nix
index 72f87e359c08..5f73b3707014 100644
--- a/pkgs/by-name/ar/argus/package.nix
+++ b/pkgs/by-name/ar/argus/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, libpcap, bison, flex, cyrus_sasl, tcp_wrappers,
+{ lib, stdenv, fetchurl, libpcap, bison, flex, cyrus-sasl, tcp_wrappers,
   pkg-config, procps, which, wget, lsof, net-snmp, perl }:
 
 stdenv.mkDerivation rec {
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config bison flex ];
-  buildInputs = [ libpcap cyrus_sasl tcp_wrappers ];
+  buildInputs = [ libpcap cyrus-sasl tcp_wrappers ];
   propagatedBuildInputs = [ procps which wget lsof net-snmp ];
 
   patchPhase = ''
diff --git a/pkgs/by-name/au/autofs5/package.nix b/pkgs/by-name/au/autofs5/package.nix
index e6595ead5466..52c143c7f215 100644
--- a/pkgs/by-name/au/autofs5/package.nix
+++ b/pkgs/by-name/au/autofs5/package.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, flex, bison, linuxHeaders, libtirpc, mount, umount, nfs-utils, e2fsprogs
-, libxml2, libkrb5, kmod, openldap, sssd, cyrus_sasl, openssl, rpcsvc-proto, pkgconf
+, libxml2, libkrb5, kmod, openldap, sssd, cyrus-sasl, openssl, rpcsvc-proto, pkgconf
 , fetchpatch, libnsl
 }:
 
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [ linuxHeaders libtirpc libxml2 libkrb5 kmod openldap sssd
-                  openssl cyrus_sasl rpcsvc-proto libnsl ];
+                  openssl cyrus-sasl rpcsvc-proto libnsl ];
 
   nativeBuildInputs = [ flex bison pkgconf libnsl.dev ];
 
diff --git a/pkgs/by-name/cy/cyrus-imapd/package.nix b/pkgs/by-name/cy/cyrus-imapd/package.nix
index 1bba318c5531..339820a0ad45 100644
--- a/pkgs/by-name/cy/cyrus-imapd/package.nix
+++ b/pkgs/by-name/cy/cyrus-imapd/package.nix
@@ -16,7 +16,7 @@
   brotli,
   coreutils,
   cunit,
-  cyrus_sasl,
+  cyrus-sasl,
   fig2dev,
   flex,
   icu,
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
       valgrind
       fig2dev
       perl
-      cyrus_sasl.dev
+      cyrus-sasl.dev
       icu
       jansson
       libbsd
@@ -125,7 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
       managesieveLibs =
         [
           zlib
-          cyrus_sasl
+          cyrus-sasl
         ]
         # Darwin doesn't have libuuid, try to build without it
         ++ lib.optional (!stdenv.hostPlatform.isDarwin) libuuid;
diff --git a/pkgs/by-name/cy/cyrus-sasl-xoauth2/package.nix b/pkgs/by-name/cy/cyrus-sasl-xoauth2/package.nix
index bc81574a0cdf..b5bceade2fd9 100644
--- a/pkgs/by-name/cy/cyrus-sasl-xoauth2/package.nix
+++ b/pkgs/by-name/cy/cyrus-sasl-xoauth2/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoconf, libtool, automake, cyrus_sasl }:
+{ lib, stdenv, fetchFromGitHub, autoconf, libtool, automake, cyrus-sasl }:
 
 stdenv.mkDerivation rec {
   pname = "cyrus-sasl-xoauth2";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoconf libtool automake ];
 
-  buildInputs = [ cyrus_sasl ];
+  buildInputs = [ cyrus-sasl ];
 
   preConfigure = "./autogen.sh";
 
diff --git a/pkgs/by-name/cy/cyrus-sasl/cyrus-sasl-ac-try-run-fix.patch b/pkgs/by-name/cy/cyrus-sasl/cyrus-sasl-ac-try-run-fix.patch
new file mode 100644
index 000000000000..f0376792e002
--- /dev/null
+++ b/pkgs/by-name/cy/cyrus-sasl/cyrus-sasl-ac-try-run-fix.patch
@@ -0,0 +1,13 @@
+diff --git a/m4/sasl2.m4 b/m4/sasl2.m4
+index 098c853a..91d98def 100644
+--- a/m4/sasl2.m4
++++ b/m4/sasl2.m4
+@@ -350,7 +350,7 @@ int main(void)
+ 
+     return (!have_spnego);  // 0 = success, 1 = failure
+ }
+-],[ac_cv_gssapi_supports_spnego=yes],[ac_cv_gssapi_supports_spnego=no])
++],[ac_cv_gssapi_supports_spnego=yes],[ac_cv_gssapi_supports_spnego=no],[ac_cv_gssapi_supports_spnego=no])
+     LIBS="$cmu_save_LIBS"
+   ])
+   AS_IF([test "$ac_cv_gssapi_supports_spnego" = yes],[
diff --git a/pkgs/by-name/cy/cyrus-sasl/package.nix b/pkgs/by-name/cy/cyrus-sasl/package.nix
new file mode 100644
index 000000000000..e98ae4cbb109
--- /dev/null
+++ b/pkgs/by-name/cy/cyrus-sasl/package.nix
@@ -0,0 +1,66 @@
+{ lib, stdenv, fetchurl, fetchpatch, openssl, openldap, libkrb5, db, gettext
+, pam, libxcrypt, fixDarwinDylibNames, autoreconfHook, enableLdap ? false
+, buildPackages, pruneLibtoolFiles, nixosTests }:
+
+stdenv.mkDerivation rec {
+  pname = "cyrus-sasl";
+  version = "2.1.28";
+
+  src = fetchurl {
+    urls =
+      [ "https://github.com/cyrusimap/${pname}/releases/download/${pname}-${version}/${pname}-${version}.tar.gz"
+        "http://www.cyrusimap.org/releases/${pname}-${version}.tar.gz"
+        "http://www.cyrusimap.org/releases/old/${pname}-${version}.tar.gz"
+      ];
+    sha256 = "sha256-fM/Gq9Ae1nwaCSSzU+Um8bdmsh9C1FYu5jWo6/xbs4w=";
+  };
+
+  patches = [
+    # Fix cross-compilation
+    ./cyrus-sasl-ac-try-run-fix.patch
+    # make compatible with openssl3. can probably be dropped with any release after 2.1.28
+    (fetchpatch {
+      url = "https://github.com/cyrusimap/cyrus-sasl/compare/cb549ef71c5bb646fe583697ebdcaba93267a237...dfaa62392e7caecc6ecf0097b4d73738ec4fc0a8.patch";
+      hash = "sha256-pc0cZqj1QoxDqgd/j/5q3vWONEPrTm4Pr6MzHlfjRCc=";
+    })
+  ];
+
+  outputs = [ "bin" "dev" "out" "man" "devdoc" ];
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [ autoreconfHook pruneLibtoolFiles ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
+  buildInputs =
+    [ openssl db gettext libkrb5 libxcrypt ]
+    ++ lib.optional enableLdap openldap
+    ++ lib.optional stdenv.hostPlatform.isLinux pam;
+
+  configureFlags = [
+    "--with-openssl=${openssl.dev}"
+    "--with-plugindir=${placeholder "out"}/lib/sasl2"
+    "--with-saslauthd=/run/saslauthd"
+    "--enable-login"
+    "--enable-shared"
+  ] ++ lib.optional enableLdap "--with-ldap=${openldap.dev}"
+    ++ lib.optionals (stdenv.targetPlatform.useLLVM or false) [
+      "--disable-sample"
+      "CFLAGS=-DTIME_WITH_SYS_TIME"
+    ];
+
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  };
+
+  installFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "framedir=$(out)/Library/Frameworks/SASL2.framework" ];
+
+  passthru.tests = {
+    inherit (nixosTests) parsedmarc postfix;
+  };
+
+  meta = with lib; {
+    homepage = "https://www.cyrusimap.org/sasl";
+    description = "Library for adding authentication support to connection-based protocols";
+    platforms = platforms.unix;
+    license = licenses.bsdOriginal;
+  };
+}
diff --git a/pkgs/by-name/cy/cyrus_sasl/cyrus-sasl-ac-try-run-fix.patch b/pkgs/by-name/cy/cyrus_sasl/cyrus-sasl-ac-try-run-fix.patch
deleted file mode 100644
index f0376792e002..000000000000
--- a/pkgs/by-name/cy/cyrus_sasl/cyrus-sasl-ac-try-run-fix.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/m4/sasl2.m4 b/m4/sasl2.m4
-index 098c853a..91d98def 100644
---- a/m4/sasl2.m4
-+++ b/m4/sasl2.m4
-@@ -350,7 +350,7 @@ int main(void)
- 
-     return (!have_spnego);  // 0 = success, 1 = failure
- }
--],[ac_cv_gssapi_supports_spnego=yes],[ac_cv_gssapi_supports_spnego=no])
-+],[ac_cv_gssapi_supports_spnego=yes],[ac_cv_gssapi_supports_spnego=no],[ac_cv_gssapi_supports_spnego=no])
-     LIBS="$cmu_save_LIBS"
-   ])
-   AS_IF([test "$ac_cv_gssapi_supports_spnego" = yes],[
diff --git a/pkgs/by-name/cy/cyrus_sasl/package.nix b/pkgs/by-name/cy/cyrus_sasl/package.nix
deleted file mode 100644
index e98ae4cbb109..000000000000
--- a/pkgs/by-name/cy/cyrus_sasl/package.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ lib, stdenv, fetchurl, fetchpatch, openssl, openldap, libkrb5, db, gettext
-, pam, libxcrypt, fixDarwinDylibNames, autoreconfHook, enableLdap ? false
-, buildPackages, pruneLibtoolFiles, nixosTests }:
-
-stdenv.mkDerivation rec {
-  pname = "cyrus-sasl";
-  version = "2.1.28";
-
-  src = fetchurl {
-    urls =
-      [ "https://github.com/cyrusimap/${pname}/releases/download/${pname}-${version}/${pname}-${version}.tar.gz"
-        "http://www.cyrusimap.org/releases/${pname}-${version}.tar.gz"
-        "http://www.cyrusimap.org/releases/old/${pname}-${version}.tar.gz"
-      ];
-    sha256 = "sha256-fM/Gq9Ae1nwaCSSzU+Um8bdmsh9C1FYu5jWo6/xbs4w=";
-  };
-
-  patches = [
-    # Fix cross-compilation
-    ./cyrus-sasl-ac-try-run-fix.patch
-    # make compatible with openssl3. can probably be dropped with any release after 2.1.28
-    (fetchpatch {
-      url = "https://github.com/cyrusimap/cyrus-sasl/compare/cb549ef71c5bb646fe583697ebdcaba93267a237...dfaa62392e7caecc6ecf0097b4d73738ec4fc0a8.patch";
-      hash = "sha256-pc0cZqj1QoxDqgd/j/5q3vWONEPrTm4Pr6MzHlfjRCc=";
-    })
-  ];
-
-  outputs = [ "bin" "dev" "out" "man" "devdoc" ];
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [ autoreconfHook pruneLibtoolFiles ]
-    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
-  buildInputs =
-    [ openssl db gettext libkrb5 libxcrypt ]
-    ++ lib.optional enableLdap openldap
-    ++ lib.optional stdenv.hostPlatform.isLinux pam;
-
-  configureFlags = [
-    "--with-openssl=${openssl.dev}"
-    "--with-plugindir=${placeholder "out"}/lib/sasl2"
-    "--with-saslauthd=/run/saslauthd"
-    "--enable-login"
-    "--enable-shared"
-  ] ++ lib.optional enableLdap "--with-ldap=${openldap.dev}"
-    ++ lib.optionals (stdenv.targetPlatform.useLLVM or false) [
-      "--disable-sample"
-      "CFLAGS=-DTIME_WITH_SYS_TIME"
-    ];
-
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
-  };
-
-  installFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "framedir=$(out)/Library/Frameworks/SASL2.framework" ];
-
-  passthru.tests = {
-    inherit (nixosTests) parsedmarc postfix;
-  };
-
-  meta = with lib; {
-    homepage = "https://www.cyrusimap.org/sasl";
-    description = "Library for adding authentication support to connection-based protocols";
-    platforms = platforms.unix;
-    license = licenses.bsdOriginal;
-  };
-}
diff --git a/pkgs/by-name/da/dante/package.nix b/pkgs/by-name/da/dante/package.nix
index 9b99f51aef59..2aa54afaa504 100644
--- a/pkgs/by-name/da/dante/package.nix
+++ b/pkgs/by-name/da/dante/package.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, fetchpatch, autoreconfHook
-, pam, libkrb5, cyrus_sasl, miniupnpc, libxcrypt }:
+, pam, libkrb5, cyrus-sasl, miniupnpc, libxcrypt }:
 
 let
   remove_getaddrinfo_checks = stdenv.hostPlatform.isMips64 || !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ pam libkrb5 cyrus_sasl miniupnpc libxcrypt ];
+  buildInputs = [ pam libkrb5 cyrus-sasl miniupnpc libxcrypt ];
 
   configureFlags = if !stdenv.hostPlatform.isDarwin
     then [ "--with-libc=libc.so.6" ]
diff --git a/pkgs/by-name/gn/gnome-boxes/package.nix b/pkgs/by-name/gn/gnome-boxes/package.nix
index 70c1f03eb141..37d7a8e41426 100644
--- a/pkgs/by-name/gn/gnome-boxes/package.nix
+++ b/pkgs/by-name/gn/gnome-boxes/package.nix
@@ -25,7 +25,7 @@
   yajl,
   gmp,
   gdbm,
-  cyrus_sasl,
+  cyrus-sasl,
   gnome,
   adwaita-icon-theme,
   librsvg,
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     acl
-    cyrus_sasl
+    cyrus-sasl
     gdbm
     glib
     glib-networking
diff --git a/pkgs/by-name/gt/gtk-vnc/package.nix b/pkgs/by-name/gt/gtk-vnc/package.nix
index 6ffed3604c64..1facbea9e32f 100644
--- a/pkgs/by-name/gt/gtk-vnc/package.nix
+++ b/pkgs/by-name/gt/gtk-vnc/package.nix
@@ -8,7 +8,7 @@
 , cairo
 , glib
 , pkg-config
-, cyrus_sasl
+, cyrus-sasl
 , pulseaudioSupport ? stdenv.hostPlatform.isLinux
 , libpulseaudio
 , libgcrypt
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     zlib
     glib
     libgcrypt
-    cyrus_sasl
+    cyrus-sasl
     gtk3
   ] ++ lib.optionals pulseaudioSupport [
     libpulseaudio
diff --git a/pkgs/by-name/in/insulator2/package.nix b/pkgs/by-name/in/insulator2/package.nix
index 876f89b4ca1a..aa0d0a8d99c5 100644
--- a/pkgs/by-name/in/insulator2/package.nix
+++ b/pkgs/by-name/in/insulator2/package.nix
@@ -10,7 +10,7 @@
 , gtk3
 , webkitgtk_4_0
 , perl
-, cyrus_sasl
+, cyrus-sasl
 , stdenv
 , yarnConfigHook
 , nodejs-slim
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     cargo-tauri_1.hook
     yarnConfigHook
     nodejs-slim
-    cyrus_sasl
+    cyrus-sasl
     jq
     moreutils # for sponge
   ];
diff --git a/pkgs/by-name/ld/ldapvi/package.nix b/pkgs/by-name/ld/ldapvi/package.nix
index d30f8465ff37..52a63f3aaf1d 100644
--- a/pkgs/by-name/ld/ldapvi/package.nix
+++ b/pkgs/by-name/ld/ldapvi/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchgit, openldap, openssl, popt, glib, libxcrypt, ncurses, readline, pkg-config, cyrus_sasl, autoconf, automake }:
+{ lib, stdenv, fetchgit, openldap, openssl, popt, glib, libxcrypt, ncurses, readline, pkg-config, cyrus-sasl, autoconf, automake }:
 
 stdenv.mkDerivation {
   pname = "ldapvi";
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [ pkg-config autoconf automake ];
-  buildInputs = [ openldap openssl popt glib libxcrypt ncurses readline cyrus_sasl ];
+  buildInputs = [ openldap openssl popt glib libxcrypt ncurses readline cyrus-sasl ];
 
   preConfigure = ''
     cd ldapvi
diff --git a/pkgs/by-name/li/libmemcached/package.nix b/pkgs/by-name/li/libmemcached/package.nix
index 053cd91be2d9..ab0f1aae3c91 100644
--- a/pkgs/by-name/li/libmemcached/package.nix
+++ b/pkgs/by-name/li/libmemcached/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fetchpatch, cyrus_sasl, libevent }:
+{ lib, stdenv, fetchurl, fetchpatch, cyrus-sasl, libevent }:
 
 stdenv.mkDerivation rec {
   pname = "libmemcached";
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional stdenv.hostPlatform.isMusl ./musl-fixes.patch;
 
   buildInputs = [ libevent ];
-  propagatedBuildInputs = [ cyrus_sasl ];
+  propagatedBuildInputs = [ cyrus-sasl ];
 
   env.NIX_CFLAGS_COMPILE = "-fpermissive";
 
diff --git a/pkgs/by-name/li/lighttpd/package.nix b/pkgs/by-name/li/lighttpd/package.nix
index b169e5a83dab..41a7414c6eb9 100644
--- a/pkgs/by-name/li/lighttpd/package.nix
+++ b/pkgs/by-name/li/lighttpd/package.nix
@@ -6,7 +6,7 @@
 , enableMysql ? false, libmysqlclient
 , enableLdap ? false, openldap
 , enablePam ? false, linux-pam
-, enableSasl ? false, cyrus_sasl
+, enableSasl ? false, cyrus-sasl
 , enableWebDAV ? false, sqlite, libuuid
 , enableExtendedAttrs ? false
 , perl
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
              ++ lib.optional enableMysql libmysqlclient
              ++ lib.optional enableLdap openldap
              ++ lib.optional enablePam linux-pam
-             ++ lib.optional enableSasl cyrus_sasl
+             ++ lib.optional enableSasl cyrus-sasl
              ++ lib.optional enableWebDAV sqlite
              ++ lib.optional enableWebDAV libuuid;
 
diff --git a/pkgs/by-name/me/memcached/package.nix b/pkgs/by-name/me/memcached/package.nix
index 52dee4aa95dd..b991818fe10b 100644
--- a/pkgs/by-name/me/memcached/package.nix
+++ b/pkgs/by-name/me/memcached/package.nix
@@ -1,4 +1,4 @@
-{lib, stdenv, fetchurl, cyrus_sasl, libevent, nixosTests }:
+{lib, stdenv, fetchurl, cyrus-sasl, libevent, nixosTests }:
 
 stdenv.mkDerivation rec {
   version = "1.6.31";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
      "ac_cv_c_endian=${if stdenv.hostPlatform.isBigEndian then "big" else "little"}"
   ];
 
-  buildInputs = [cyrus_sasl libevent];
+  buildInputs = [cyrus-sasl libevent];
 
   hardeningEnable = [ "pie" ];
 
diff --git a/pkgs/by-name/mu/mutt/package.nix b/pkgs/by-name/mu/mutt/package.nix
index 8cf62ff05dae..a30adbf86078 100644
--- a/pkgs/by-name/mu/mutt/package.nix
+++ b/pkgs/by-name/mu/mutt/package.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, fetchpatch, ncurses, which, perl
 , gdbm
 , openssl
-, cyrus_sasl
+, cyrus-sasl
 , gnupg
 , gpgme
 , libkrb5
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional headerCache  gdbm
     ++ lib.optional sslSupport   openssl
     ++ lib.optional gssSupport   libkrb5
-    ++ lib.optional saslSupport  cyrus_sasl;
+    ++ lib.optional saslSupport  cyrus-sasl;
 
   configureFlags = [
     (lib.enableFeature headerCache  "hcache")
diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index dd499fbf5397..c87b610b4710 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, fetchpatch, lib, pkg-config, util-linux, libcap, libtirpc, libevent
 , sqlite, libkrb5, kmod, libuuid, keyutils, lvm2, systemd, coreutils, tcp_wrappers
-, python3, buildPackages, nixosTests, rpcsvc-proto, openldap, cyrus_sasl, libxml2
+, python3, buildPackages, nixosTests, rpcsvc-proto, openldap, cyrus-sasl, libxml2
 , enablePython ? true, enableLdap ? true
 }:
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   ] ++ lib.optional enablePython python3
   ++ lib.optionals enableLdap [
     openldap
-    cyrus_sasl
+    cyrus-sasl
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/nm/nmh/package.nix b/pkgs/by-name/nm/nmh/package.nix
index e32da2708a5b..fdbc3f730f82 100644
--- a/pkgs/by-name/nm/nmh/package.nix
+++ b/pkgs/by-name/nm/nmh/package.nix
@@ -3,7 +3,7 @@
 , autoreconfHook
 , bison
 , coreutils
-, cyrus_sasl
+, cyrus-sasl
 , db
 , fetchFromSavannah
 , flex
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    cyrus_sasl
+    cyrus-sasl
     db
     gdbm
     liblockfile
diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
index 5a941240559a..9a1349f6a982 100644
--- a/pkgs/by-name/op/openldap/package.nix
+++ b/pkgs/by-name/op/openldap/package.nix
@@ -3,7 +3,7 @@
 , fetchurl
 
 # dependencies
-, cyrus_sasl
+, cyrus-sasl
 , groff
 , libsodium
 , libtool
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    (cyrus_sasl.override {
+    (cyrus-sasl.override {
       inherit openssl;
     })
     libsodium
diff --git a/pkgs/by-name/sp/spice-gtk/package.nix b/pkgs/by-name/sp/spice-gtk/package.nix
index 048ba14f5f93..1b2cb954fe56 100644
--- a/pkgs/by-name/sp/spice-gtk/package.nix
+++ b/pkgs/by-name/sp/spice-gtk/package.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchurl
 , acl
-, cyrus_sasl
+, cyrus-sasl
 , docbook_xsl
 , libepoxy
 , gettext
@@ -99,7 +99,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
-    cyrus_sasl
+    cyrus-sasl
     libepoxy
     gtk3
     json-glib
diff --git a/pkgs/by-name/sp/spice/package.nix b/pkgs/by-name/sp/spice/package.nix
index 4ac1b1cdee11..91433f6f9284 100644
--- a/pkgs/by-name/sp/spice/package.nix
+++ b/pkgs/by-name/sp/spice/package.nix
@@ -16,7 +16,7 @@
 , spice-protocol
 , python3
 , glib
-, cyrus_sasl
+, cyrus-sasl
 , libcacard
 , lz4
 , libopus
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    cyrus_sasl
+    cyrus-sasl
     glib
     gst_all_1.gst-plugins-base
     libXext
diff --git a/pkgs/by-name/sq/squid/package.nix b/pkgs/by-name/sq/squid/package.nix
index 998b2d9ada44..e1c4ec7bcf5f 100644
--- a/pkgs/by-name/sq/squid/package.nix
+++ b/pkgs/by-name/sq/squid/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, perl, openldap, pam, db, cyrus_sasl, libcap
+{ lib, stdenv, fetchurl, perl, openldap, pam, db, cyrus-sasl, libcap
 , expat, libxml2, openssl, pkg-config, systemd
 , cppunit
 }:
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    perl openldap db cyrus_sasl expat libxml2 openssl
+    perl openldap db cyrus-sasl expat libxml2 openssl
   ] ++ lib.optionals stdenv.hostPlatform.isLinux [ libcap pam systemd ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/st/stratovirt/package.nix b/pkgs/by-name/st/stratovirt/package.nix
index 695a021a26da..97b45696d572 100644
--- a/pkgs/by-name/st/stratovirt/package.nix
+++ b/pkgs/by-name/st/stratovirt/package.nix
@@ -1,5 +1,5 @@
 { lib, rustPlatform, fetchgit
-, pkg-config, pixman, libcap_ng, cyrus_sasl
+, pkg-config, pixman, libcap_ng, cyrus-sasl
 , libpulseaudio, gtk3, libusbgx, alsa-lib
 , linuxHeaders, libseccomp
 }:
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     pixman
     libcap_ng
-    cyrus_sasl
+    cyrus-sasl
     libpulseaudio
     gtk3
     libusbgx
diff --git a/pkgs/by-name/wl/wlvncc/package.nix b/pkgs/by-name/wl/wlvncc/package.nix
index a4d34e383c24..76a658884890 100644
--- a/pkgs/by-name/wl/wlvncc/package.nix
+++ b/pkgs/by-name/wl/wlvncc/package.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , aml
-, cyrus_sasl
+, cyrus-sasl
 , ffmpeg
 , gnutls
 , libGL
@@ -42,7 +42,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     aml
-    cyrus_sasl
+    cyrus-sasl
     ffmpeg
     gnutls
     libGL
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 2a92ef16dc6f..f0f366f875dd 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -736,7 +736,7 @@ self: super: builtins.intersectAttrs super {
   spatial-rotations = dontCheck super.spatial-rotations;
 
   LDAP = dontCheck (overrideCabal (drv: {
-    librarySystemDepends = drv.librarySystemDepends or [] ++ [ pkgs.cyrus_sasl.dev ];
+    librarySystemDepends = drv.librarySystemDepends or [] ++ [ pkgs.cyrus-sasl.dev ];
   }) super.LDAP);
 
   # Not running the "example" test because it requires a binary from lsps test
diff --git a/pkgs/development/libraries/mailcore2/default.nix b/pkgs/development/libraries/mailcore2/default.nix
index 1381a48315df..a511f52f3342 100644
--- a/pkgs/development/libraries/mailcore2/default.nix
+++ b/pkgs/development/libraries/mailcore2/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, cmake, libetpan, icu, cyrus_sasl, libctemplate
+{ stdenv, lib, fetchFromGitHub, cmake, libetpan, icu, cyrus-sasl, libctemplate
 , libuchardet, pkg-config, glib, html-tidy, libxml2, libuuid, openssl
 , darwin
 }:
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkg-config ];
   buildInputs = [
-    libetpan cyrus_sasl libctemplate libuchardet
+    libetpan cyrus-sasl libctemplate libuchardet
     html-tidy libxml2 openssl
   ] ++ lib.optionals stdenv.hostPlatform.isLinux [
     glib
diff --git a/pkgs/development/libraries/mongoc/default.nix b/pkgs/development/libraries/mongoc/default.nix
index 577ca980cbf2..e1cd121a7a55 100644
--- a/pkgs/development/libraries/mongoc/default.nix
+++ b/pkgs/development/libraries/mongoc/default.nix
@@ -7,7 +7,7 @@
 , zlib
 , zstd
 , icu
-, cyrus_sasl
+, cyrus-sasl
 , snappy
 , darwin
 }:
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     zlib
     zstd
     icu
-    cyrus_sasl
+    cyrus-sasl
     snappy
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk_11_0.frameworks.Security
diff --git a/pkgs/development/libraries/mongocxx/default.nix b/pkgs/development/libraries/mongocxx/default.nix
index 415e7ca96e3a..5b9f5a1e66e8 100644
--- a/pkgs/development/libraries/mongocxx/default.nix
+++ b/pkgs/development/libraries/mongocxx/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , mongoc
 , openssl
-, cyrus_sasl
+, cyrus-sasl
 , cmake
 , validatePkgConfig
 , testers
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     mongoc
     openssl
-    cyrus_sasl
+    cyrus-sasl
   ] ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.Security;
 
   cmakeFlags = [
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 62d1cf91c85c..782aeb90956f 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -9,7 +9,6 @@
 , clang
 , coreutils
 , curl
-, cyrus_sasl
 , dbus
 , expat
 , fetchFromGitHub
diff --git a/pkgs/development/php-packages/memcached/default.nix b/pkgs/development/php-packages/memcached/default.nix
index 1b85b25671ae..93996401c8f0 100644
--- a/pkgs/development/php-packages/memcached/default.nix
+++ b/pkgs/development/php-packages/memcached/default.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   php,
-  cyrus_sasl,
+  cyrus-sasl,
   zlib,
   pkg-config,
   libmemcached,
@@ -29,7 +29,7 @@ buildPecl rec {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    cyrus_sasl
+    cyrus-sasl
     zlib
   ];
 
diff --git a/pkgs/development/php-packages/mongodb/default.nix b/pkgs/development/php-packages/mongodb/default.nix
index 35b722e03fac..5df9e7d00354 100644
--- a/pkgs/development/php-packages/mongodb/default.nix
+++ b/pkgs/development/php-packages/mongodb/default.nix
@@ -6,7 +6,7 @@
   libiconv,
   pcre2,
   pkg-config,
-  cyrus_sasl,
+  cyrus-sasl,
   icu64,
   openssl,
   snappy,
@@ -29,7 +29,7 @@ buildPecl rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs =
     [
-      cyrus_sasl
+      cyrus-sasl
       icu64
       openssl
       snappy
diff --git a/pkgs/development/python-modules/bonsai/default.nix b/pkgs/development/python-modules/bonsai/default.nix
index ad14127686ce..0013c0c1f199 100644
--- a/pkgs/development/python-modules/bonsai/default.nix
+++ b/pkgs/development/python-modules/bonsai/default.nix
@@ -4,7 +4,7 @@
   pythonOlder,
   fetchFromGitHub,
   setuptools,
-  cyrus_sasl,
+  cyrus-sasl,
   openldap,
   gevent,
   tornado,
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   buildInputs = [
-    cyrus_sasl
+    cyrus-sasl
     openldap
   ];
 
diff --git a/pkgs/development/python-modules/bytewax/default.nix b/pkgs/development/python-modules/bytewax/default.nix
index d7fe5f9a00ec..a78029214add 100644
--- a/pkgs/development/python-modules/bytewax/default.nix
+++ b/pkgs/development/python-modules/bytewax/default.nix
@@ -11,7 +11,7 @@
   rustPlatform,
 
   # native dependencies
-  cyrus_sasl,
+  cyrus-sasl,
   openssl,
   protobuf,
 
@@ -68,7 +68,7 @@ buildPythonPackage rec {
 
   buildInputs = [
     openssl
-    cyrus_sasl
+    cyrus-sasl
     protobuf
   ];
 
diff --git a/pkgs/development/python-modules/pylibmc/default.nix b/pkgs/development/python-modules/pylibmc/default.nix
index e5730dfeb614..3227a6aa2511 100644
--- a/pkgs/development/python-modules/pylibmc/default.nix
+++ b/pkgs/development/python-modules/pylibmc/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  cyrus_sasl,
+  cyrus-sasl,
   fetchPypi,
   libmemcached,
   pythonOlder,
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   };
 
   buildInputs = [
-    cyrus_sasl
+    cyrus-sasl
     libmemcached
     zlib
   ];
diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
index 97e8967e8fd6..02414d6510a4 100644
--- a/pkgs/development/python-modules/python-ldap/default.nix
+++ b/pkgs/development/python-modules/python-ldap/default.nix
@@ -11,7 +11,7 @@
 
   # native dependencies
   openldap,
-  cyrus_sasl,
+  cyrus-sasl,
 
   pyasn1,
   pyasn1-modules,
@@ -42,7 +42,7 @@ buildPythonPackage rec {
 
   buildInputs = [
     openldap
-    cyrus_sasl
+    cyrus-sasl
   ];
 
   dependencies = [
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1e5420467e12..4d8ee8aece94 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1602,8 +1602,8 @@ let
       preConfigure = ''
         patchShebangs configure
         '';
-      PKGCONFIG_CFLAGS = "-I${pkgs.openssl.dev}/include -I${pkgs.cyrus_sasl.dev}/include -I${pkgs.zlib.dev}/include";
-      PKGCONFIG_LIBS = "-Wl,-rpath,${lib.getLib pkgs.openssl}/lib -L${lib.getLib pkgs.openssl}/lib -L${pkgs.cyrus_sasl.out}/lib -L${pkgs.zlib.out}/lib -lssl -lcrypto -lsasl2 -lz";
+      PKGCONFIG_CFLAGS = "-I${pkgs.openssl.dev}/include -I${pkgs.cyrus-sasl.dev}/include -I${pkgs.zlib.dev}/include";
+      PKGCONFIG_LIBS = "-Wl,-rpath,${lib.getLib pkgs.openssl}/lib -L${lib.getLib pkgs.openssl}/lib -L${pkgs.cyrus-sasl.out}/lib -L${pkgs.zlib.out}/lib -lssl -lcrypto -lsasl2 -lz";
     });
 
     ChemmineOB = old.ChemmineOB.overrideAttrs (attrs: {
diff --git a/pkgs/development/tools/mysql-shell/8.nix b/pkgs/development/tools/mysql-shell/8.nix
index 702c88de4db1..0092422fe1cf 100644
--- a/pkgs/development/tools/mysql-shell/8.nix
+++ b/pkgs/development/tools/mysql-shell/8.nix
@@ -26,7 +26,7 @@
   ncurses,
   libfido2,
   python3,
-  cyrus_sasl,
+  cyrus-sasl,
   openldap,
   antlr,
 }:
@@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
       re2
       ncurses
       libfido2
-      cyrus_sasl
+      cyrus-sasl
       openldap
       python3
       antlr.runtime.cpp
diff --git a/pkgs/development/tools/mysql-shell/innovation.nix b/pkgs/development/tools/mysql-shell/innovation.nix
index 75bd98d9681a..96408b3fe3ad 100644
--- a/pkgs/development/tools/mysql-shell/innovation.nix
+++ b/pkgs/development/tools/mysql-shell/innovation.nix
@@ -26,7 +26,7 @@
   ncurses,
   libfido2,
   python3,
-  cyrus_sasl,
+  cyrus-sasl,
   openldap,
   antlr,
 }:
@@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
       re2
       ncurses
       libfido2
-      cyrus_sasl
+      cyrus-sasl
       openldap
       python3
       antlr.runtime.cpp
diff --git a/pkgs/kde/gear/kdepim-runtime/default.nix b/pkgs/kde/gear/kdepim-runtime/default.nix
index e3cd581afcd5..864dbcbbc0e3 100644
--- a/pkgs/kde/gear/kdepim-runtime/default.nix
+++ b/pkgs/kde/gear/kdepim-runtime/default.nix
@@ -5,7 +5,7 @@
   qtnetworkauth,
   qtspeech,
   qtwebengine,
-  cyrus_sasl,
+  cyrus-sasl,
   lib,
   libetebase,
   libkgapi,
@@ -24,14 +24,14 @@ mkKdeDerivation {
     qtnetworkauth
     qtspeech
     qtwebengine
-    cyrus_sasl
+    cyrus-sasl
     libetebase
   ];
 
   qtWrapperArgs = [
     "--prefix SASL_PATH : ${
       lib.makeSearchPath "lib/sasl2" [
-        cyrus_sasl.out
+        cyrus-sasl.out
         libkgapi
       ]
     }"
diff --git a/pkgs/kde/gear/kimap/default.nix b/pkgs/kde/gear/kimap/default.nix
index 3f5bc4496070..135aa52c5372 100644
--- a/pkgs/kde/gear/kimap/default.nix
+++ b/pkgs/kde/gear/kimap/default.nix
@@ -1,9 +1,9 @@
 {
   mkKdeDerivation,
-  cyrus_sasl,
+  cyrus-sasl,
 }:
 mkKdeDerivation {
   pname = "kimap";
 
-  extraBuildInputs = [ cyrus_sasl ];
+  extraBuildInputs = [ cyrus-sasl ];
 }
diff --git a/pkgs/kde/gear/kldap/default.nix b/pkgs/kde/gear/kldap/default.nix
index 7c3e9b960002..8593d1b14cc5 100644
--- a/pkgs/kde/gear/kldap/default.nix
+++ b/pkgs/kde/gear/kldap/default.nix
@@ -1,13 +1,13 @@
 {
   mkKdeDerivation,
-  cyrus_sasl,
+  cyrus-sasl,
   openldap,
 }:
 mkKdeDerivation {
   pname = "kldap";
 
   extraBuildInputs = [
-    cyrus_sasl
+    cyrus-sasl
     openldap
   ];
 }
diff --git a/pkgs/kde/gear/ksmtp/default.nix b/pkgs/kde/gear/ksmtp/default.nix
index 290456b3273d..c3cd2d42f973 100644
--- a/pkgs/kde/gear/ksmtp/default.nix
+++ b/pkgs/kde/gear/ksmtp/default.nix
@@ -1,13 +1,13 @@
 {
   mkKdeDerivation,
   qt5compat,
-  cyrus_sasl,
+  cyrus-sasl,
 }:
 mkKdeDerivation {
   pname = "ksmtp";
 
   extraBuildInputs = [
     qt5compat
-    cyrus_sasl
+    cyrus-sasl
   ];
 }
diff --git a/pkgs/kde/gear/libkgapi/default.nix b/pkgs/kde/gear/libkgapi/default.nix
index 43322955a26a..eae2224ce18f 100644
--- a/pkgs/kde/gear/libkgapi/default.nix
+++ b/pkgs/kde/gear/libkgapi/default.nix
@@ -1,13 +1,13 @@
 {
   mkKdeDerivation,
   qttools,
-  cyrus_sasl,
+  cyrus-sasl,
 }:
 mkKdeDerivation {
   pname = "libkgapi";
 
   extraBuildInputs = [
     qttools
-    cyrus_sasl
+    cyrus-sasl
   ];
 }
diff --git a/pkgs/kde/gear/libksieve/default.nix b/pkgs/kde/gear/libksieve/default.nix
index e36d8995687e..363f846adf9a 100644
--- a/pkgs/kde/gear/libksieve/default.nix
+++ b/pkgs/kde/gear/libksieve/default.nix
@@ -1,13 +1,13 @@
 {
   mkKdeDerivation,
   qtwebengine,
-  cyrus_sasl,
+  cyrus-sasl,
 }:
 mkKdeDerivation {
   pname = "libksieve";
 
   extraBuildInputs = [
     qtwebengine
-    cyrus_sasl
+    cyrus-sasl
   ];
 }
diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
index b3395c7a4cea..e1013de7a664 100644
--- a/pkgs/os-specific/linux/sssd/default.nix
+++ b/pkgs/os-specific/linux/sssd/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, autoreconfHook, makeWrapper, glibc, adcli, augeas, dnsutils, c-ares, curl,
-  cyrus_sasl, ding-libs, libnl, libunistring, nss, samba, nfs-utils, doxygen,
+  cyrus-sasl, ding-libs, libnl, libunistring, nss, samba, nfs-utils, doxygen,
   python3, pam, popt, talloc, tdb, tevent, pkg-config, ldb, openldap,
   pcre2, libkrb5, cifs-utils, glib, keyutils, dbus, fakeroot, libxslt, libxml2,
   libuuid, systemd, nspr, check, cmocka, uid_wrapper, p11-kit,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   #   libtool:   error: error: relink '_py3sss.la' with the above command before installing i
   enableParallelInstalling = false;
   nativeBuildInputs = [ autoreconfHook makeWrapper pkg-config doxygen ];
-  buildInputs = [ augeas dnsutils c-ares curl cyrus_sasl ding-libs libnl libunistring nss
+  buildInputs = [ augeas dnsutils c-ares curl cyrus-sasl ding-libs libnl libunistring nss
                   samba nfs-utils p11-kit python3 popt
                   talloc tdb tevent ldb pam openldap pcre2 libkrb5
                   cifs-utils glib keyutils dbus fakeroot libxslt libxml2
diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
index 7a2c42fad1f9..fc5a2babf6b7 100644
--- a/pkgs/servers/mail/dovecot/default.nix
+++ b/pkgs/servers/mail/dovecot/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, fetchurl, perl, pkg-config, systemd, openssl
 , bzip2, zlib, lz4, inotify-tools, pam, libcap, coreutils
-, clucene_core_2, icu, openldap, libsodium, libstemmer, cyrus_sasl
+, clucene_core_2, icu, openldap, libsodium, libstemmer, cyrus-sasl
 , nixosTests
 , fetchpatch
 # Auth modules
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ perl pkg-config ];
   buildInputs =
-    [ openssl bzip2 zlib lz4 clucene_core_2 icu openldap libsodium libstemmer cyrus_sasl.dev ]
+    [ openssl bzip2 zlib lz4 clucene_core_2 icu openldap libsodium libstemmer cyrus-sasl.dev ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux) [ systemd pam libcap inotify-tools ]
     ++ lib.optional withMySQL libmysqlclient
     ++ lib.optional withPgSQL postgresql
diff --git a/pkgs/servers/mail/postfix/default.nix b/pkgs/servers/mail/postfix/default.nix
index 4bd224039b66..429c29481dae 100644
--- a/pkgs/servers/mail/postfix/default.nix
+++ b/pkgs/servers/mail/postfix/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, makeWrapper, gnused, db, openssl, cyrus_sasl, libnsl
+{ stdenv, lib, fetchurl, makeWrapper, gnused, db, openssl, cyrus-sasl, libnsl
 , coreutils, findutils, gnugrep, gawk, icu, pcre2, m4
 , fetchpatch
 , buildPackages, nixosTests
@@ -10,7 +10,7 @@
 
 let
   ccargs = lib.concatStringsSep " " ([
-    "-DUSE_TLS" "-DUSE_SASL_AUTH" "-DUSE_CYRUS_SASL" "-I${cyrus_sasl.dev}/include/sasl"
+    "-DUSE_TLS" "-DUSE_SASL_AUTH" "-DUSE_CYRUS_SASL" "-I${cyrus-sasl.dev}/include/sasl"
     "-DHAS_DB_BYPASS_MAKEDEFS_CHECK"
    ] ++ lib.optional withPgSQL "-DHAS_PGSQL"
      ++ lib.optionals withMySQL [ "-DHAS_MYSQL" "-I${libmysqlclient.dev}/include/mysql" "-L${libmysqlclient}/lib/mysql" ]
@@ -33,7 +33,7 @@ in stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ makeWrapper m4 ];
-  buildInputs = [ db openssl cyrus_sasl icu libnsl pcre2 ]
+  buildInputs = [ db openssl cyrus-sasl icu libnsl pcre2 ]
     ++ lib.optional withPgSQL postgresql
     ++ lib.optional withMySQL libmysqlclient
     ++ lib.optional withSQLite sqlite
diff --git a/pkgs/servers/sql/percona-server/8_0.nix b/pkgs/servers/sql/percona-server/8_0.nix
index 3c9e97d5eea0..69c52632533d 100644
--- a/pkgs/servers/sql/percona-server/8_0.nix
+++ b/pkgs/servers/sql/percona-server/8_0.nix
@@ -35,7 +35,7 @@
   hostname,
   makeWrapper,
   # Percona-specific deps
-  cyrus_sasl,
+  cyrus-sasl,
   gnumake,
   openldap,
 }:
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
       libfido2
       openldap
       perl
-      cyrus_sasl
+      cyrus-sasl
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       numactl
diff --git a/pkgs/servers/sql/percona-server/8_4.nix b/pkgs/servers/sql/percona-server/8_4.nix
index 9b8621e40900..bbd591c3db66 100644
--- a/pkgs/servers/sql/percona-server/8_4.nix
+++ b/pkgs/servers/sql/percona-server/8_4.nix
@@ -36,7 +36,7 @@
   makeWrapper,
   systemd,
   # Percona-specific deps
-  cyrus_sasl,
+  cyrus-sasl,
   gnumake,
   openldap,
   # optional: different malloc implementations
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
       libfido2
       openldap
       perl
-      cyrus_sasl
+      cyrus-sasl
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       numactl
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 6cc22dd8bb0d..ca95dee9422b 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -247,7 +247,7 @@ let
       brotli
       cmake
       cpio
-      cyrus_sasl
+      cyrus-sasl
       ed
       expat
       flex
diff --git a/pkgs/tools/backup/percona-xtrabackup/generic.nix b/pkgs/tools/backup/percona-xtrabackup/generic.nix
index 3f4cdd86cf10..1d1e799e7f9f 100644
--- a/pkgs/tools/backup/percona-xtrabackup/generic.nix
+++ b/pkgs/tools/backup/percona-xtrabackup/generic.nix
@@ -8,7 +8,7 @@
   makeWrapper,
   pkg-config,
   curl,
-  cyrus_sasl,
+  cyrus-sasl,
   libaio,
   libedit,
   libev,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     [
       (curl.override { inherit openssl; })
-      cyrus_sasl
+      cyrus-sasl
       libaio
       libedit
       libevent
diff --git a/pkgs/tools/networking/isync/default.nix b/pkgs/tools/networking/isync/default.nix
index 280be724a8aa..61a5653c7de1 100644
--- a/pkgs/tools/networking/isync/default.nix
+++ b/pkgs/tools/networking/isync/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, pkg-config, perl
-, openssl, db, cyrus_sasl, zlib
+, openssl, db, cyrus-sasl, zlib
 , Security
 # Disabled by default as XOAUTH2 is an "OBSOLETE" SASL mechanism and this relies
 # on a package that isn't really maintained anymore:
@@ -21,12 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config perl ]
     ++ lib.optionals withCyrusSaslXoauth2 [ makeWrapper ];
-  buildInputs = [ openssl db cyrus_sasl zlib ]
+  buildInputs = [ openssl db cyrus-sasl zlib ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
 
   postInstall = lib.optionalString withCyrusSaslXoauth2 ''
     wrapProgram "$out/bin/mbsync" \
-        --prefix SASL_PATH : "${lib.makeSearchPath "lib/sasl2" [ cyrus-sasl-xoauth2 cyrus_sasl.out ]}"
+        --prefix SASL_PATH : "${lib.makeSearchPath "lib/sasl2" [ cyrus-sasl-xoauth2 cyrus-sasl.out ]}"
   '';
 
   meta = with lib; {
diff --git a/pkgs/tools/system/collectd/plugins.nix b/pkgs/tools/system/collectd/plugins.nix
index 7202ec795e8b..2fe59d4cfc9f 100644
--- a/pkgs/tools/system/collectd/plugins.nix
+++ b/pkgs/tools/system/collectd/plugins.nix
@@ -7,7 +7,7 @@
 , libdbi
 , libesmtp
 , libgcrypt
-, libmemcached, cyrus_sasl
+, libmemcached, cyrus-sasl
 , libmodbus
 , libmicrohttpd
 , libmnl
@@ -78,7 +78,7 @@ let
     java.buildInputs = [ jdk libgcrypt libxml2 ];
     log_logstash.buildInputs = [ yajl ];
     lua.buildInputs = [ lua ];
-    memcachec.buildInputs = [ libmemcached cyrus_sasl ];
+    memcachec.buildInputs = [ libmemcached cyrus-sasl ];
     modbus.buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libmodbus ];
     mqtt.buildInputs = [ mosquitto ];
     mysql.buildInputs = lib.optionals (libmysqlclient != null) [
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 33ba8b9bfdfe..f4aad7387a76 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -279,6 +279,7 @@ mapAliases {
   clang-tools_19 = llvmPackages_19.clang-tools; # Added 2024-08-21
 
   cq-editor = throw "cq-editor has been removed, as it use a dependency that was disabled since python 3.8 and was last updated in 2021"; # Added 2024-05-13
+  cyrus_sasl = lib.warn "cyrus_sasl has been renamed to cyrus-sasl" cyrus-sasl; # Added 2024-11-25
 
   ### D ###
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df92a77ea844..33315c7d6e31 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9049,7 +9049,7 @@ with pkgs;
     kerberos = krb5.override {
       withVerto = true;
     };
-    sasl = cyrus_sasl;
+    sasl = cyrus-sasl;
     samba = samba4.override {
       enableLDAP = true;
     };
@@ -11826,7 +11826,7 @@ with pkgs;
   mongodb = hiPrio mongodb-7_0;
 
   mongodb-6_0 = darwin.apple_sdk_11_0.callPackage ../servers/nosql/mongodb/6.0.nix {
-    sasl = cyrus_sasl;
+    sasl = cyrus-sasl;
     boost = boost178.override { enableShared = false; };
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
     stdenv = if stdenv.hostPlatform.isDarwin then
@@ -11839,7 +11839,7 @@ with pkgs;
   };
 
   mongodb-7_0 = darwin.apple_sdk_11_0.callPackage ../servers/nosql/mongodb/7.0.nix {
-    sasl = cyrus_sasl;
+    sasl = cyrus-sasl;
     boost = boost179.override { enableShared = false; };
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
     stdenv = if stdenv.hostPlatform.isDarwin then
@@ -15604,7 +15604,7 @@ with pkgs;
     sublime-merge-dev;
 
   inherit (callPackages ../applications/version-management/subversion {
-    sasl = cyrus_sasl;
+    sasl = cyrus-sasl;
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
   }) subversion;
 
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 83130505ffe4..4e4cb883c709 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -8,7 +8,7 @@
 , pkg-config
 , bzip2
 , curl
-, cyrus_sasl
+, cyrus-sasl
 , enchant2
 , freetds
 , gd
@@ -448,14 +448,14 @@ in {
         }
         {
           name = "ldap";
-          buildInputs = [ openldap cyrus_sasl ];
+          buildInputs = [ openldap cyrus-sasl ];
           configureFlags = [
             "--with-ldap"
             "LDAP_DIR=${openldap.dev}"
             "LDAP_INCDIR=${openldap.dev}/include"
             "LDAP_LIBDIR=${openldap.out}/lib"
           ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-            "--with-ldap-sasl=${cyrus_sasl.dev}"
+            "--with-ldap-sasl=${cyrus-sasl.dev}"
           ];
           doCheck = false;
         }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3a984265610b..f5a1c7ffbe60 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13057,7 +13057,7 @@ self: super: with self; {
   python-jsonrpc-server = callPackage ../development/python-modules/python-jsonrpc-server { };
 
   python-ldap = callPackage ../development/python-modules/python-ldap {
-    inherit (pkgs) openldap cyrus_sasl;
+    inherit (pkgs) openldap cyrus-sasl;
   };
 
   python-ldap-test = callPackage ../development/python-modules/python-ldap-test { };
