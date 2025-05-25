From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] dovecot: add 2.4.0 alongside 2.3.21.1
Date: Sun, 25 May 2025 20:12:32 +0000
Message-ID: <410912.patch.38ebac0d9b1a@nixpkgs.nixlore.dev>
In-Reply-To: <410912@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912/commits/38ebac0d9b1ad21de86fc6a862d5323571c6a06b
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dovecot/2_3.nix     |  22 +++
 pkgs/by-name/do/dovecot/generic.nix | 206 ++++++++++++++++++++++++++++
 pkgs/by-name/do/dovecot/package.nix | 203 +--------------------------
 pkgs/top-level/all-packages.nix     |   3 +
 4 files changed, 235 insertions(+), 199 deletions(-)
 create mode 100644 pkgs/by-name/do/dovecot/2_3.nix
 create mode 100644 pkgs/by-name/do/dovecot/generic.nix

diff --git a/pkgs/by-name/do/dovecot/2_3.nix b/pkgs/by-name/do/dovecot/2_3.nix
new file mode 100644
index 000000000000..7f191f5df4a1
--- /dev/null
+++ b/pkgs/by-name/do/dovecot/2_3.nix
@@ -0,0 +1,22 @@
+{
+  callPackage,
+  fetchpatch,
+}:
+callPackage ./generic.nix { } {
+  version = "2.3.21.1";
+  hash = "sha256-LZCheMQpdhEIi/farlSSo7w9WrYyjDoDLrQl0sJJCX4=";
+  patches = [
+    # Fix loading extended modules.
+    ./load-extended-modules.patch
+    # fix openssl 3.0 compatibility
+    (fetchpatch {
+      url = "https://salsa.debian.org/debian/dovecot/-/raw/debian/1%252.3.19.1+dfsg1-2/debian/patches/Support-openssl-3.0.patch";
+      hash = "sha256-PbBB1jIY3jIC8Js1NY93zkV0gISGUq7Nc67Ul5tN7sw=";
+    })
+    (fetchpatch {
+      name = "dovecot-test-data-stack-drop-bogus-assertion.patch";
+      url = "https://github.com/dovecot/core/commit/9f642dd868db6e7401f24e4fb4031b5bdca8aae7.patch";
+      hash = "sha256-dAX80dRqOba9Fkzl11ChYJ6vqcgfkaw/o+TOQKCnnns=";
+    })
+  ];
+}
diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
new file mode 100644
index 000000000000..7c766afcb231
--- /dev/null
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -0,0 +1,206 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  flex,
+  bison,
+  perl,
+  pkg-config,
+  systemd,
+  openssl,
+  bzip2,
+  lz4,
+  zlib,
+  zstd,
+  xz,
+  inotify-tools,
+  pam,
+  libcap,
+  coreutils,
+  clucene_core_2,
+  icu75,
+  libexttextcat,
+  openldap,
+  libsodium,
+  libstemmer,
+  cyrus_sasl,
+  nixosTests,
+  rpcsvc-proto,
+  libtirpc,
+  withApparmor ? false,
+  libapparmor,
+  withUnwind ? false,
+  libunwind,
+  # Auth modules
+  withMySQL ? false,
+  libmysqlclient,
+  withPgSQL ? false,
+  libpq,
+  withSQLite ? true,
+  sqlite,
+  withLua ? false,
+  lua5_3,
+}:
+{
+  version,
+  hash,
+  patches ? [ ],
+}:
+stdenv.mkDerivation {
+  pname = "dovecot";
+  inherit version;
+
+  nativeBuildInputs = [
+    flex
+    bison
+    perl
+    pkg-config
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ];
+
+  buildInputs = [
+    openssl
+    bzip2
+    lz4
+    zlib
+    zstd
+    xz
+    clucene_core_2
+    icu75
+    libexttextcat
+    openldap
+    libsodium
+    libstemmer
+    cyrus_sasl.dev
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    systemd
+    pam
+    libcap
+    inotify-tools
+  ]
+  ++ lib.optional (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin) libtirpc
+  ++ lib.optional withApparmor libapparmor
+  ++ lib.optional withUnwind libunwind
+  ++ lib.optional withMySQL libmysqlclient
+  ++ lib.optional withPgSQL libpq
+  ++ lib.optional withSQLite sqlite
+  ++ lib.optional withLua lua5_3;
+
+  src = fetchurl {
+    url = "https://dovecot.org/releases/${lib.versions.majorMinor version}/dovecot-${version}.tar.gz";
+    inherit hash;
+  };
+
+  enableParallelBuilding = true;
+
+  postPatch = ''
+    sed -i -E \
+      -e 's!/bin/sh\b!${stdenv.shell}!g' \
+      -e 's!([^[:alnum:]/_-])/bin/([[:alnum:]]+)\b!\1${coreutils}/bin/\2!g' \
+      -e 's!([^[:alnum:]/_-])(head|sleep|cat)\b!\1${coreutils}/bin/\2!g' \
+      src/lib-program-client/test-program-client-local.c
+
+    patchShebangs src/lib-smtp/test-bin/*.sh
+    sed -i -s -E 's!\bcat\b!${coreutils}/bin/cat!g' src/lib-smtp/test-bin/*.sh
+
+    patchShebangs src/config/settings-get.pl
+  ''
+  + (
+    let
+      filePath =
+        if lib.strings.versionAtLeast version "2.4" then
+          "src/lib-auth/test-password-scheme.c"
+        else
+          "src/auth/test-libpassword.c";
+    in
+    ''
+      # DES-encrypted passwords are not supported by Nixpkgs anymore
+      substituteInPlace ${filePath} --replace-fail 'test_password_scheme("CRYPT", "{CRYPT}//EsnG9FLTKjo", "test");' ""
+    ''
+  )
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    export systemdsystemunitdir=$out/etc/systemd/system
+  '';
+
+  # We need this for sysconfdir, see remark below.
+  installFlags = [ "DESTDIR=$(out)" ];
+
+  postInstall = ''
+    cp -r $out/$out/* $out
+    rm -rf $out/$(echo "$out" | cut -d "/" -f2)
+  '';
+
+  patches =
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      # fix timespec calls
+      ./timespec.patch
+    ]
+    ++ patches;
+
+  configureFlags = [
+    # It will hardcode this for /var/lib/dovecot.
+    # http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=626211
+    "--localstatedir=/var"
+    # We need this so utilities default to reading /etc/dovecot/dovecot.conf file.
+    "--sysconfdir=/etc"
+    "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
+    "--with-ldap"
+    "--with-ssl=openssl"
+    "--with-zlib"
+    "--with-bzlib"
+    "--with-lz4"
+    "--with-ldap"
+    "--with-lucene"
+    "--with-icu"
+    "--with-textcat"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "i_cv_epoll_works=${if stdenv.hostPlatform.isLinux then "yes" else "no"}"
+    "i_cv_posix_fallocate_works=${if stdenv.hostPlatform.isDarwin then "no" else "yes"}"
+    "i_cv_inotify_works=${if stdenv.hostPlatform.isLinux then "yes" else "no"}"
+    "i_cv_signed_size_t=no"
+    "i_cv_signed_time_t=yes"
+    "i_cv_c99_vsnprintf=yes"
+    "lib_cv_va_copy=yes"
+    "i_cv_mmap_plays_with_write=yes"
+    "i_cv_gmtime_max_time_t=${toString stdenv.hostPlatform.parsed.cpu.bits}"
+    "i_cv_signed_time_t=yes"
+    "i_cv_fd_passing=yes"
+    "lib_cv_va_copy=yes"
+    "lib_cv___va_copy=yes"
+    "lib_cv_va_val_copy=yes"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux "--with-systemd"
+  ++ lib.optional stdenv.hostPlatform.isDarwin "--enable-static"
+  ++ lib.optional withMySQL "--with-mysql"
+  ++ lib.optional withPgSQL "--with-pgsql"
+  ++ lib.optional withSQLite "--with-sqlite"
+  ++ lib.optional withLua "--with-lua";
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  meta = {
+    homepage = "https://dovecot.org/";
+    description = "Open source IMAP and POP3 email server written with security primarily in mind";
+    license = with lib.licenses; [
+      mit
+      publicDomain
+      lgpl21Only
+      bsd3
+      bsdOriginal
+    ];
+    mainProgram = "dovecot";
+    maintainers = with lib.maintainers; [
+      fpletz
+    ];
+    teams = [ lib.teams.helsinki-systems ];
+    platforms = lib.platforms.unix;
+  };
+  passthru = {
+    tests = {
+      opensmtpd-interaction = nixosTests.opensmtpd;
+      inherit (nixosTests) dovecot;
+    };
+  };
+}
diff --git a/pkgs/by-name/do/dovecot/package.nix b/pkgs/by-name/do/dovecot/package.nix
index 92757140467b..0d39368fd19b 100644
--- a/pkgs/by-name/do/dovecot/package.nix
+++ b/pkgs/by-name/do/dovecot/package.nix
@@ -1,204 +1,9 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  flex,
-  bison,
-  perl,
-  pkg-config,
-  systemd,
-  openssl,
-  bzip2,
-  lz4,
-  zlib,
-  zstd,
-  xz,
-  inotify-tools,
-  pam,
-  libcap,
-  coreutils,
-  clucene_core_2,
-  icu75,
-  libexttextcat,
-  libsodium,
-  libstemmer,
-  cyrus_sasl,
-  nixosTests,
-  fetchpatch,
-  rpcsvc-proto,
-  libtirpc,
-  withApparmor ? false,
-  libapparmor,
-  withLDAP ? true,
-  openldap,
-  withUnwind ? false,
-  libunwind,
-  # Auth modules
-  withMySQL ? false,
-  libmysqlclient,
-  withPgSQL ? false,
-  libpq,
-  withSQLite ? true,
-  sqlite,
-  withLua ? false,
-  lua5_3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dovecot";
-  version = "2.3.21.1";
-
-  nativeBuildInputs = [
-    flex
-    bison
-    perl
-    pkg-config
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ];
-
-  buildInputs = [
-    openssl
-    bzip2
-    lz4
-    zlib
-    zstd
-    xz
-    clucene_core_2
-    icu75
-    libexttextcat
-    libsodium
-    libstemmer
-    cyrus_sasl.dev
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux) [
-    systemd
-    pam
-    libcap
-    inotify-tools
-  ]
-  ++ lib.optional (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin) libtirpc
-  ++ lib.optional withApparmor libapparmor
-  ++ lib.optional withLDAP openldap
-  ++ lib.optional withUnwind libunwind
-  ++ lib.optional withMySQL libmysqlclient
-  ++ lib.optional withPgSQL libpq
-  ++ lib.optional withSQLite sqlite
-  ++ lib.optional withLua lua5_3;
-
-  src = fetchurl {
-    url = "https://dovecot.org/releases/${lib.versions.majorMinor version}/${pname}-${version}.tar.gz";
-    hash = "sha256-LZCheMQpdhEIi/farlSSo7w9WrYyjDoDLrQl0sJJCX4=";
-  };
-
-  enableParallelBuilding = true;
-
-  postPatch = ''
-    sed -i -E \
-      -e 's!/bin/sh\b!${stdenv.shell}!g' \
-      -e 's!([^[:alnum:]/_-])/bin/([[:alnum:]]+)\b!\1${coreutils}/bin/\2!g' \
-      -e 's!([^[:alnum:]/_-])(head|sleep|cat)\b!\1${coreutils}/bin/\2!g' \
-      src/lib-program-client/test-program-client-local.c
-
-    patchShebangs src/lib-smtp/test-bin/*.sh
-    sed -i -s -E 's!\bcat\b!${coreutils}/bin/cat!g' src/lib-smtp/test-bin/*.sh
-
-    patchShebangs src/config/settings-get.pl
-
-    # DES-encrypted passwords are not supported by NixPkgs anymore
-    sed '/test_password_scheme("CRYPT"/d' -i src/auth/test-libpassword.c
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    export systemdsystemunitdir=$out/etc/systemd/system
-  '';
-
-  # We need this for sysconfdir, see remark below.
-  installFlags = [ "DESTDIR=$(out)" ];
-
-  postInstall = ''
-    cp -r $out/$out/* $out
-    rm -rf $out/$(echo "$out" | cut -d "/" -f2)
-  '';
-
+{ callPackage }:
+callPackage ./generic.nix { } {
+  version = "2.4.0";
+  hash = "sha256-6Q5J+MMbCaUIJJpP7oYF+qZf4yCBm/ytryUkEmJT1a4=";
   patches = [
     # Fix loading extended modules.
     ./load-extended-modules.patch
-    # fix openssl 3.0 compatibility
-    (fetchpatch {
-      url = "https://salsa.debian.org/debian/dovecot/-/raw/debian/1%252.3.19.1+dfsg1-2/debian/patches/Support-openssl-3.0.patch";
-      hash = "sha256-PbBB1jIY3jIC8Js1NY93zkV0gISGUq7Nc67Ul5tN7sw=";
-    })
-    # Fix build with gcc15
-    (fetchpatch {
-      name = "dovecot-test-data-stack-drop-bogus-assertion.patch";
-      url = "https://github.com/dovecot/core/commit/9f642dd868db6e7401f24e4fb4031b5bdca8aae7.patch";
-      hash = "sha256-dAX80dRqOba9Fkzl11ChYJ6vqcgfkaw/o+TOQKCnnns=";
-    })
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # fix timespec calls
-    ./timespec.patch
   ];
-
-  configureFlags = [
-    # It will hardcode this for /var/lib/dovecot.
-    # http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=626211
-    "--localstatedir=/var"
-    # We need this so utilities default to reading /etc/dovecot/dovecot.conf file.
-    "--sysconfdir=/etc"
-    "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
-    "--with-ssl=openssl"
-    "--with-zlib"
-    "--with-bzlib"
-    "--with-lz4"
-    "--with-lucene"
-    "--with-icu"
-    "--with-textcat"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "i_cv_epoll_works=${lib.boolToYesNo stdenv.hostPlatform.isLinux}"
-    "i_cv_posix_fallocate_works=${lib.boolToYesNo stdenv.hostPlatform.isDarwin}"
-    "i_cv_inotify_works=${lib.boolToYesNo stdenv.hostPlatform.isLinux}"
-    "i_cv_signed_size_t=no"
-    "i_cv_signed_time_t=yes"
-    "i_cv_c99_vsnprintf=yes"
-    "lib_cv_va_copy=yes"
-    "i_cv_mmap_plays_with_write=yes"
-    "i_cv_gmtime_max_time_t=${toString stdenv.hostPlatform.parsed.cpu.bits}"
-    "i_cv_signed_time_t=yes"
-    "i_cv_fd_passing=yes"
-    "lib_cv_va_copy=yes"
-    "lib_cv___va_copy=yes"
-    "lib_cv_va_val_copy=yes"
-  ]
-  ++ lib.optional stdenv.hostPlatform.isLinux "--with-systemd"
-  ++ lib.optional stdenv.hostPlatform.isDarwin "--enable-static"
-  ++ lib.optional withLDAP "--with-ldap"
-  ++ lib.optional withLua "--with-lua"
-  ++ lib.optional withMySQL "--with-mysql"
-  ++ lib.optional withPgSQL "--with-pgsql"
-  ++ lib.optional withSQLite "--with-sqlite";
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  meta = {
-    homepage = "https://dovecot.org/";
-    description = "Open source IMAP and POP3 email server written with security primarily in mind";
-    license = with lib.licenses; [
-      mit
-      publicDomain
-      lgpl21Only
-      bsd3
-      bsdOriginal
-    ];
-    mainProgram = "dovecot";
-    maintainers = with lib.maintainers; [
-      fpletz
-    ];
-    teams = [ lib.teams.helsinki-systems ];
-    platforms = lib.platforms.unix;
-  };
-  passthru.tests = {
-    opensmtpd-interaction = nixosTests.opensmtpd;
-    inherit (nixosTests) dovecot;
-  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1ad51ba358c..a6b8414b92ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8976,6 +8976,9 @@ with pkgs;
 
   dodgy = with python3Packages; toPythonApplication dodgy;
 
+  dovecot_2_3 = callPackage ../by-name/do/dovecot/2_3.nix { };
+  dovecot_2_4 = callPackage ../by-name/do/dovecot/package.nix { };
+
   prosody = callPackage ../servers/xmpp/prosody {
     withExtraLibs = [ ];
     withExtraLuaPackages = _: [ ];
