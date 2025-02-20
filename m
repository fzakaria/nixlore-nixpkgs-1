From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] postfix: move to pkgs/by-name
Date: Thu, 20 Feb 2025 00:17:04 +0000
Message-ID: <383517.patch.5d35ce9b838d@nixpkgs.nixlore.dev>
In-Reply-To: <383517@nixpkgs.nixlore.dev>
References: <383517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383517/commits/5d35ce9b838d88d4992215bb5f0edc071deb3749
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postfix/package.nix           | 200 ++++++++++++++++++
 .../po/postfix/post-install-script.patch      |  28 +++
 .../po/postfix/postfix-script-shell.patch     |  21 ++
 .../po/postfix/relative-symlinks.patch        |  13 ++
 pkgs/by-name/po/postfix/update.sh             |  10 +
 pkgs/servers/mail/postfix/default.nix         | 200 ------------------
 .../mail/postfix/post-install-script.patch    |  28 ---
 .../mail/postfix/postfix-script-shell.patch   |  21 --
 .../mail/postfix/relative-symlinks.patch      |  13 --
 pkgs/servers/mail/postfix/update.sh           |  10 -
 pkgs/top-level/all-packages.nix               |   2 -
 11 files changed, 272 insertions(+), 274 deletions(-)
 create mode 100644 pkgs/by-name/po/postfix/package.nix
 create mode 100644 pkgs/by-name/po/postfix/post-install-script.patch
 create mode 100644 pkgs/by-name/po/postfix/postfix-script-shell.patch
 create mode 100644 pkgs/by-name/po/postfix/relative-symlinks.patch
 create mode 100755 pkgs/by-name/po/postfix/update.sh
 delete mode 100644 pkgs/servers/mail/postfix/default.nix
 delete mode 100644 pkgs/servers/mail/postfix/post-install-script.patch
 delete mode 100644 pkgs/servers/mail/postfix/postfix-script-shell.patch
 delete mode 100644 pkgs/servers/mail/postfix/relative-symlinks.patch
 delete mode 100755 pkgs/servers/mail/postfix/update.sh

diff --git a/pkgs/by-name/po/postfix/package.nix b/pkgs/by-name/po/postfix/package.nix
new file mode 100644
index 000000000000..0932e7adee6f
--- /dev/null
+++ b/pkgs/by-name/po/postfix/package.nix
@@ -0,0 +1,200 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  makeWrapper,
+  gnused,
+  db,
+  openssl,
+  cyrus_sasl,
+  libnsl,
+  coreutils,
+  findutils,
+  gnugrep,
+  gawk,
+  icu,
+  pcre2,
+  m4,
+  fetchpatch,
+  buildPackages,
+  nixosTests,
+  withLDAP ? true,
+  openldap,
+  withPgSQL ? false,
+  libpq,
+  withMySQL ? false,
+  libmysqlclient,
+  withSQLite ? false,
+  sqlite,
+}:
+
+let
+  ccargs = lib.concatStringsSep " " (
+    [
+      "-DUSE_TLS"
+      "-DUSE_SASL_AUTH"
+      "-DUSE_CYRUS_SASL"
+      "-I${cyrus_sasl.dev}/include/sasl"
+      "-DHAS_DB_BYPASS_MAKEDEFS_CHECK"
+    ]
+    ++ lib.optional withPgSQL "-DHAS_PGSQL"
+    ++ lib.optionals withMySQL [
+      "-DHAS_MYSQL"
+      "-I${libmysqlclient.dev}/include/mysql"
+      "-L${libmysqlclient}/lib/mysql"
+    ]
+    ++ lib.optional withSQLite "-DHAS_SQLITE"
+    ++ lib.optionals withLDAP [
+      "-DHAS_LDAP"
+      "-DUSE_LDAP_SASL"
+    ]
+  );
+  auxlibs = lib.concatStringsSep " " (
+    [
+      "-ldb"
+      "-lnsl"
+      "-lresolv"
+      "-lsasl2"
+      "-lcrypto"
+      "-lssl"
+    ]
+    ++ lib.optional withPgSQL "-lpq"
+    ++ lib.optional withMySQL "-lmysqlclient"
+    ++ lib.optional withSQLite "-lsqlite3"
+    ++ lib.optional withLDAP "-lldap"
+  );
+
+in
+stdenv.mkDerivation rec {
+  pname = "postfix";
+  version = "3.10.1";
+
+  src = fetchurl {
+    url = "https://de.postfix.org/ftpmirror/official/postfix-${version}.tar.gz";
+    hash = "sha256-dYaNt6jtJSzToUwTo844Pd1CVjFgwCAn0GEgLuNnmb8=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    m4
+  ];
+  buildInputs =
+    [
+      db
+      openssl
+      cyrus_sasl
+      icu
+      libnsl
+      pcre2
+    ]
+    ++ lib.optional withPgSQL libpq
+    ++ lib.optional withMySQL libmysqlclient
+    ++ lib.optional withSQLite sqlite
+    ++ lib.optional withLDAP openldap;
+
+  hardeningDisable = [ "format" ];
+  hardeningEnable = [ "pie" ];
+
+  patches = [
+    ./postfix-script-shell.patch
+    ./post-install-script.patch
+    ./relative-symlinks.patch
+
+    # glibc 2.34 compat
+    (fetchpatch {
+      url = "https://src.fedoraproject.org/rpms/postfix/raw/2f9d42453e67ebc43f786d98262a249037f80a77/f/postfix-3.6.2-glibc-234-build-fix.patch";
+      sha256 = "sha256-xRUL5gaoIt6HagGlhsGwvwrAfYvzMgydsltYMWvl9BI=";
+    })
+  ];
+
+  postPatch =
+    lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+      sed -e 's!bin/postconf!${buildPackages.postfix}/bin/postconf!' -i postfix-install
+    ''
+    + ''
+      sed -e '/^PATH=/d' -i postfix-install
+      sed -e "s|@PACKAGE@|$out|" -i conf/post-install
+
+      # post-install need skip permissions check/set on all symlinks following to /nix/store
+      sed -e "s|@NIX_STORE@|$NIX_STORE|" -i conf/post-install
+    '';
+
+  postConfigure = ''
+    export command_directory=$out/sbin
+    export config_directory=/etc/postfix
+    export meta_directory=$out/etc/postfix
+    export daemon_directory=$out/libexec/postfix
+    export data_directory=/var/lib/postfix/data
+    export html_directory=$out/share/postfix/doc/html
+    export mailq_path=$out/bin/mailq
+    export manpage_directory=$out/share/man
+    export newaliases_path=$out/bin/newaliases
+    export queue_directory=/var/lib/postfix/queue
+    export readme_directory=$out/share/postfix/doc
+    export sendmail_path=$out/bin/sendmail
+
+    makeFlagsArray+=(AR=$AR _AR=$AR RANLIB=$RANLIB _RANLIB=$RANLIB)
+
+    make makefiles CCARGS='${ccargs}' AUXLIBS='${auxlibs}'
+  '';
+
+  enableParallelBuilding = true;
+
+  NIX_LDFLAGS = lib.optionalString withLDAP "-llber";
+
+  installTargets = [ "non-interactive-package" ];
+
+  installFlags = [ "install_root=installdir" ];
+
+  postInstall = ''
+    mkdir -p $out
+    mv -v installdir/$out/* $out/
+    cp -rv installdir/etc $out
+    sed -e '/^PATH=/d' -i $out/libexec/postfix/post-install
+    wrapProgram $out/libexec/postfix/post-install \
+      --prefix PATH ":" ${
+        lib.makeBinPath [
+          coreutils
+          findutils
+          gnugrep
+        ]
+      }
+    wrapProgram $out/libexec/postfix/postfix-script \
+      --prefix PATH ":" ${
+        lib.makeBinPath [
+          coreutils
+          findutils
+          gnugrep
+          gawk
+          gnused
+        ]
+      }
+
+    # Avoid dev-only outputs from being retained in final closure.
+    # `makedefs.out` is a documenttation-only file. It should be safe
+    # to store invalid store paths there.
+    sed -e "s|$NIX_STORE/[a-z0-9]\{32\}-|$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" -i $out/etc/postfix/makedefs.out
+  '';
+
+  passthru = {
+    tests = { inherit (nixosTests) postfix postfix-raise-smtpd-tls-security-level; };
+
+    updateScript = ./update.sh;
+  };
+
+  meta = with lib; {
+    homepage = "http://www.postfix.org/";
+    changelog = "https://www.postfix.org/announcements/postfix-${version}.html";
+    description = "Fast, easy to administer, and secure mail server";
+    license = with licenses; [
+      ipl10
+      epl20
+    ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      globin
+      dotlambda
+      lewo
+    ];
+  };
+}
diff --git a/pkgs/by-name/po/postfix/post-install-script.patch b/pkgs/by-name/po/postfix/post-install-script.patch
new file mode 100644
index 000000000000..350fbf929b74
--- /dev/null
+++ b/pkgs/by-name/po/postfix/post-install-script.patch
@@ -0,0 +1,28 @@
+--- a/conf/post-install	1970-01-01 03:00:01.000000000 +0300
++++ b/conf/post-install	2016-01-20 13:25:18.382233172 +0200
+@@ -254,6 +254,8 @@
+ }
+ 
+ # Bootstrapping problem.
++meta_directory="@PACKAGE@/etc/postfix"
++command_directory="@PACKAGE@/bin"
+ 
+ if [ -n "$command_directory" ]
+ then
+@@ -528,7 +530,16 @@
+ 	    # Skip uninstalled files.
+ 	    case $path in
+ 	    no|no/*) continue;;
++        # Skip immutable files from package, correct permissions provided by Nix.
++        @PACKAGE@/*) continue;
+ 	    esac
++        # Also skip symlinks following to /nix/store
++        if test -L $path; then
++            case "$(readlink $path)" in
++                @NIX_STORE@/*) continue;
++            esac
++        fi
++
+ 	    # Pick up the flags.
+ 	    case $flags in *u*) upgrade_flag=1;; *) upgrade_flag=;; esac
+ 	    case $flags in *c*) create_flag=1;; *) create_flag=;; esac
diff --git a/pkgs/by-name/po/postfix/postfix-script-shell.patch b/pkgs/by-name/po/postfix/postfix-script-shell.patch
new file mode 100644
index 000000000000..4f5d2f611110
--- /dev/null
+++ b/pkgs/by-name/po/postfix/postfix-script-shell.patch
@@ -0,0 +1,21 @@
+diff --git a/conf/postfix-script b/conf/postfix-script
+index 19088a6..04fae23 100755
+--- a/conf/postfix-script
++++ b/conf/postfix-script
+@@ -43,7 +43,6 @@ FATAL="$LOGGER -p fatal"
+ PANIC="$LOGGER -p panic"
+ 
+ umask 022
+-SHELL=/bin/sh
+ 
+ #
+ # Can't do much without these in place.
+@@ -229,7 +228,7 @@ status)
+ check-fatal)
+ 	# This command is NOT part of the public interface.
+ 
+-	$SHELL $daemon_directory/post-install create-missing || {
++	$daemon_directory/post-install create-missing || {
+ 		$FATAL unable to create missing queue directories
+ 		exit 1
+ 	}
diff --git a/pkgs/by-name/po/postfix/relative-symlinks.patch b/pkgs/by-name/po/postfix/relative-symlinks.patch
new file mode 100644
index 000000000000..f7a2078c0343
--- /dev/null
+++ b/pkgs/by-name/po/postfix/relative-symlinks.patch
@@ -0,0 +1,13 @@
+diff --git a/postfix-install b/postfix/postfix-install
+index 1662c3d..0f20ec0 100644
+--- a/postfix-install
++++ b/postfix-install
+@@ -336,7 +336,7 @@ compare_or_symlink() {
+ 	# 2) we cannot use mv to replace a symlink-to-directory;
+ 	# 3) "ln -n" is not in POSIX, therefore it's not portable.
+ 	# rm+ln is less atomic but this affects compatibility symlinks only.
+-	rm -f $2 && ln -sf $link $2 || exit 1
++	rm -f $2 && ln -rsf $link $2 || exit 1
+     }
+ }
+ 
diff --git a/pkgs/by-name/po/postfix/update.sh b/pkgs/by-name/po/postfix/update.sh
new file mode 100755
index 000000000000..eacb548bc002
--- /dev/null
+++ b/pkgs/by-name/po/postfix/update.sh
@@ -0,0 +1,10 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl pcre common-updater-scripts
+
+set -eu -o pipefail
+
+# Expect the text in format of '<a href="official/postfix-3.7.4.tar.gz">Source code</a> |'
+# Stable release goes first.
+new_version="$(curl -s http://cdn.postfix.johnriley.me/mirrors/postfix-release/index.html |
+    pcregrep -o1 '"official/postfix-([0-9.]+)[.]tar[.]gz">' | head -n1)"
+update-source-version postfix "$new_version"
diff --git a/pkgs/servers/mail/postfix/default.nix b/pkgs/servers/mail/postfix/default.nix
deleted file mode 100644
index 0932e7adee6f..000000000000
--- a/pkgs/servers/mail/postfix/default.nix
+++ /dev/null
@@ -1,200 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  makeWrapper,
-  gnused,
-  db,
-  openssl,
-  cyrus_sasl,
-  libnsl,
-  coreutils,
-  findutils,
-  gnugrep,
-  gawk,
-  icu,
-  pcre2,
-  m4,
-  fetchpatch,
-  buildPackages,
-  nixosTests,
-  withLDAP ? true,
-  openldap,
-  withPgSQL ? false,
-  libpq,
-  withMySQL ? false,
-  libmysqlclient,
-  withSQLite ? false,
-  sqlite,
-}:
-
-let
-  ccargs = lib.concatStringsSep " " (
-    [
-      "-DUSE_TLS"
-      "-DUSE_SASL_AUTH"
-      "-DUSE_CYRUS_SASL"
-      "-I${cyrus_sasl.dev}/include/sasl"
-      "-DHAS_DB_BYPASS_MAKEDEFS_CHECK"
-    ]
-    ++ lib.optional withPgSQL "-DHAS_PGSQL"
-    ++ lib.optionals withMySQL [
-      "-DHAS_MYSQL"
-      "-I${libmysqlclient.dev}/include/mysql"
-      "-L${libmysqlclient}/lib/mysql"
-    ]
-    ++ lib.optional withSQLite "-DHAS_SQLITE"
-    ++ lib.optionals withLDAP [
-      "-DHAS_LDAP"
-      "-DUSE_LDAP_SASL"
-    ]
-  );
-  auxlibs = lib.concatStringsSep " " (
-    [
-      "-ldb"
-      "-lnsl"
-      "-lresolv"
-      "-lsasl2"
-      "-lcrypto"
-      "-lssl"
-    ]
-    ++ lib.optional withPgSQL "-lpq"
-    ++ lib.optional withMySQL "-lmysqlclient"
-    ++ lib.optional withSQLite "-lsqlite3"
-    ++ lib.optional withLDAP "-lldap"
-  );
-
-in
-stdenv.mkDerivation rec {
-  pname = "postfix";
-  version = "3.10.1";
-
-  src = fetchurl {
-    url = "https://de.postfix.org/ftpmirror/official/postfix-${version}.tar.gz";
-    hash = "sha256-dYaNt6jtJSzToUwTo844Pd1CVjFgwCAn0GEgLuNnmb8=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    m4
-  ];
-  buildInputs =
-    [
-      db
-      openssl
-      cyrus_sasl
-      icu
-      libnsl
-      pcre2
-    ]
-    ++ lib.optional withPgSQL libpq
-    ++ lib.optional withMySQL libmysqlclient
-    ++ lib.optional withSQLite sqlite
-    ++ lib.optional withLDAP openldap;
-
-  hardeningDisable = [ "format" ];
-  hardeningEnable = [ "pie" ];
-
-  patches = [
-    ./postfix-script-shell.patch
-    ./post-install-script.patch
-    ./relative-symlinks.patch
-
-    # glibc 2.34 compat
-    (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/postfix/raw/2f9d42453e67ebc43f786d98262a249037f80a77/f/postfix-3.6.2-glibc-234-build-fix.patch";
-      sha256 = "sha256-xRUL5gaoIt6HagGlhsGwvwrAfYvzMgydsltYMWvl9BI=";
-    })
-  ];
-
-  postPatch =
-    lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-      sed -e 's!bin/postconf!${buildPackages.postfix}/bin/postconf!' -i postfix-install
-    ''
-    + ''
-      sed -e '/^PATH=/d' -i postfix-install
-      sed -e "s|@PACKAGE@|$out|" -i conf/post-install
-
-      # post-install need skip permissions check/set on all symlinks following to /nix/store
-      sed -e "s|@NIX_STORE@|$NIX_STORE|" -i conf/post-install
-    '';
-
-  postConfigure = ''
-    export command_directory=$out/sbin
-    export config_directory=/etc/postfix
-    export meta_directory=$out/etc/postfix
-    export daemon_directory=$out/libexec/postfix
-    export data_directory=/var/lib/postfix/data
-    export html_directory=$out/share/postfix/doc/html
-    export mailq_path=$out/bin/mailq
-    export manpage_directory=$out/share/man
-    export newaliases_path=$out/bin/newaliases
-    export queue_directory=/var/lib/postfix/queue
-    export readme_directory=$out/share/postfix/doc
-    export sendmail_path=$out/bin/sendmail
-
-    makeFlagsArray+=(AR=$AR _AR=$AR RANLIB=$RANLIB _RANLIB=$RANLIB)
-
-    make makefiles CCARGS='${ccargs}' AUXLIBS='${auxlibs}'
-  '';
-
-  enableParallelBuilding = true;
-
-  NIX_LDFLAGS = lib.optionalString withLDAP "-llber";
-
-  installTargets = [ "non-interactive-package" ];
-
-  installFlags = [ "install_root=installdir" ];
-
-  postInstall = ''
-    mkdir -p $out
-    mv -v installdir/$out/* $out/
-    cp -rv installdir/etc $out
-    sed -e '/^PATH=/d' -i $out/libexec/postfix/post-install
-    wrapProgram $out/libexec/postfix/post-install \
-      --prefix PATH ":" ${
-        lib.makeBinPath [
-          coreutils
-          findutils
-          gnugrep
-        ]
-      }
-    wrapProgram $out/libexec/postfix/postfix-script \
-      --prefix PATH ":" ${
-        lib.makeBinPath [
-          coreutils
-          findutils
-          gnugrep
-          gawk
-          gnused
-        ]
-      }
-
-    # Avoid dev-only outputs from being retained in final closure.
-    # `makedefs.out` is a documenttation-only file. It should be safe
-    # to store invalid store paths there.
-    sed -e "s|$NIX_STORE/[a-z0-9]\{32\}-|$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" -i $out/etc/postfix/makedefs.out
-  '';
-
-  passthru = {
-    tests = { inherit (nixosTests) postfix postfix-raise-smtpd-tls-security-level; };
-
-    updateScript = ./update.sh;
-  };
-
-  meta = with lib; {
-    homepage = "http://www.postfix.org/";
-    changelog = "https://www.postfix.org/announcements/postfix-${version}.html";
-    description = "Fast, easy to administer, and secure mail server";
-    license = with licenses; [
-      ipl10
-      epl20
-    ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      globin
-      dotlambda
-      lewo
-    ];
-  };
-}
diff --git a/pkgs/servers/mail/postfix/post-install-script.patch b/pkgs/servers/mail/postfix/post-install-script.patch
deleted file mode 100644
index 350fbf929b74..000000000000
--- a/pkgs/servers/mail/postfix/post-install-script.patch
+++ /dev/null
@@ -1,28 +0,0 @@
---- a/conf/post-install	1970-01-01 03:00:01.000000000 +0300
-+++ b/conf/post-install	2016-01-20 13:25:18.382233172 +0200
-@@ -254,6 +254,8 @@
- }
- 
- # Bootstrapping problem.
-+meta_directory="@PACKAGE@/etc/postfix"
-+command_directory="@PACKAGE@/bin"
- 
- if [ -n "$command_directory" ]
- then
-@@ -528,7 +530,16 @@
- 	    # Skip uninstalled files.
- 	    case $path in
- 	    no|no/*) continue;;
-+        # Skip immutable files from package, correct permissions provided by Nix.
-+        @PACKAGE@/*) continue;
- 	    esac
-+        # Also skip symlinks following to /nix/store
-+        if test -L $path; then
-+            case "$(readlink $path)" in
-+                @NIX_STORE@/*) continue;
-+            esac
-+        fi
-+
- 	    # Pick up the flags.
- 	    case $flags in *u*) upgrade_flag=1;; *) upgrade_flag=;; esac
- 	    case $flags in *c*) create_flag=1;; *) create_flag=;; esac
diff --git a/pkgs/servers/mail/postfix/postfix-script-shell.patch b/pkgs/servers/mail/postfix/postfix-script-shell.patch
deleted file mode 100644
index 4f5d2f611110..000000000000
--- a/pkgs/servers/mail/postfix/postfix-script-shell.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/conf/postfix-script b/conf/postfix-script
-index 19088a6..04fae23 100755
---- a/conf/postfix-script
-+++ b/conf/postfix-script
-@@ -43,7 +43,6 @@ FATAL="$LOGGER -p fatal"
- PANIC="$LOGGER -p panic"
- 
- umask 022
--SHELL=/bin/sh
- 
- #
- # Can't do much without these in place.
-@@ -229,7 +228,7 @@ status)
- check-fatal)
- 	# This command is NOT part of the public interface.
- 
--	$SHELL $daemon_directory/post-install create-missing || {
-+	$daemon_directory/post-install create-missing || {
- 		$FATAL unable to create missing queue directories
- 		exit 1
- 	}
diff --git a/pkgs/servers/mail/postfix/relative-symlinks.patch b/pkgs/servers/mail/postfix/relative-symlinks.patch
deleted file mode 100644
index f7a2078c0343..000000000000
--- a/pkgs/servers/mail/postfix/relative-symlinks.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/postfix-install b/postfix/postfix-install
-index 1662c3d..0f20ec0 100644
---- a/postfix-install
-+++ b/postfix-install
-@@ -336,7 +336,7 @@ compare_or_symlink() {
- 	# 2) we cannot use mv to replace a symlink-to-directory;
- 	# 3) "ln -n" is not in POSIX, therefore it's not portable.
- 	# rm+ln is less atomic but this affects compatibility symlinks only.
--	rm -f $2 && ln -sf $link $2 || exit 1
-+	rm -f $2 && ln -rsf $link $2 || exit 1
-     }
- }
- 
diff --git a/pkgs/servers/mail/postfix/update.sh b/pkgs/servers/mail/postfix/update.sh
deleted file mode 100755
index eacb548bc002..000000000000
--- a/pkgs/servers/mail/postfix/update.sh
+++ /dev/null
@@ -1,10 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl pcre common-updater-scripts
-
-set -eu -o pipefail
-
-# Expect the text in format of '<a href="official/postfix-3.7.4.tar.gz">Source code</a> |'
-# Stable release goes first.
-new_version="$(curl -s http://cdn.postfix.johnriley.me/mirrors/postfix-release/index.html |
-    pcregrep -o1 '"official/postfix-([0-9.]+)[.]tar[.]gz">' | head -n1)"
-update-source-version postfix "$new_version"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a53e50bc9eb..85555409a1cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11448,8 +11448,6 @@ with pkgs;
     tbb = tbb_2021_11;
   };
 
-  postfix = callPackage ../servers/mail/postfix { };
-
   pfixtools = callPackage ../servers/mail/postfix/pfixtools.nix { };
 
   pflogsumm = callPackage ../servers/mail/postfix/pflogsumm.nix { };
