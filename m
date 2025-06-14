From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mailutils: move to pkgs/by-name
Date: Sat, 14 Jun 2025 11:53:07 +0000
Message-ID: <416667.patch.90da89f94f83@nixpkgs.nixlore.dev>
In-Reply-To: <416667@nixpkgs.nixlore.dev>
References: <416667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416667/commits/90da89f94f832b0ffa5b08c210a7bea45ee1c5e0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-descrypt-password-in-the-test-suite.patch |  59 +++++++
 .../ma/mailutils/fix-build-mb-len-max.patch   |  14 ++
 pkgs/by-name/ma/mailutils/package.nix         | 154 ++++++++++++++++++
 pkgs/by-name/ma/mailutils/path-to-cat.patch   |  52 ++++++
 pkgs/tools/networking/mailutils/default.nix   | 154 ------------------
 ...-descrypt-password-in-the-test-suite.patch |  59 -------
 .../mailutils/fix-build-mb-len-max.patch      |  14 --
 .../networking/mailutils/path-to-cat.patch    |  52 ------
 pkgs/top-level/all-packages.nix               |   2 -
 9 files changed, 279 insertions(+), 281 deletions(-)
 create mode 100644 pkgs/by-name/ma/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch
 create mode 100644 pkgs/by-name/ma/mailutils/fix-build-mb-len-max.patch
 create mode 100644 pkgs/by-name/ma/mailutils/package.nix
 create mode 100644 pkgs/by-name/ma/mailutils/path-to-cat.patch
 delete mode 100644 pkgs/tools/networking/mailutils/default.nix
 delete mode 100644 pkgs/tools/networking/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch
 delete mode 100644 pkgs/tools/networking/mailutils/fix-build-mb-len-max.patch
 delete mode 100644 pkgs/tools/networking/mailutils/path-to-cat.patch

diff --git a/pkgs/by-name/ma/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch b/pkgs/by-name/ma/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch
new file mode 100644
index 000000000000..ac85496018ad
--- /dev/null
+++ b/pkgs/by-name/ma/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch
@@ -0,0 +1,59 @@
+From 59a1abfa7b339bccfc228f38cc791cdacf4010d4 Mon Sep 17 00:00:00 2001
+From: Michal Sojka <michal.sojka@cvut.cz>
+Date: Sat, 1 Apr 2023 10:59:00 +0200
+Subject: [PATCH] Don't use descrypt password in the test suite
+
+The descrypt method is not considered strong and some
+distributions (like NixOS) start compiling libxcrypt without it [1].
+
+To start using different hash methods, it is not sufficient to replace
+the password hash in testsuite/etc/passwd.in, because differently
+hashed passwords contain '$' characters (e.g.
+$y$j9T$lP8UWS9GZ4zfeTVDpmtbr1$dVozXOvWQXLQyhWGX7YyW8TIQTg8EfQLUzYPp3WCWo9)
+and the test suite replaces '$'-starting strings with values of the
+corresponding variables. Since I've not found a way to escape dollars
+for TCL's subst function, we do not hardcode the passwd hash directly
+to the file, but generate it dynamically and replace it in the file
+via a variable.
+
+[1]: https://github.com/NixOS/nixpkgs/pull/220557
+---
+ pop3d/testsuite/lib/pop3d.exp | 1 +
+ testsuite/etc/passwd.in       | 2 +-
+ testsuite/lib/mailutils.exp   | 1 +
+ 3 files changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/pop3d/testsuite/lib/pop3d.exp b/pop3d/testsuite/lib/pop3d.exp
+index 930861d8a..3b67844d2 100644
+--- a/pop3d/testsuite/lib/pop3d.exp
++++ b/pop3d/testsuite/lib/pop3d.exp
+@@ -26,6 +26,7 @@ if ![mu_check_capability ENABLE_VIRTUAL_DOMAINS] {
+ }
+ 
+ set POP3D_ETC_DIR "$MU_DATA_DIR/etc"
++set MU_PASSWD_HASH [exec mkpasswd --method=yescrypt guessme]
+ mu_makespool "$MU_RC_DIR" "$POP3D_ETC_DIR"
+ mu_create_config pop3d
+ 
+diff --git a/testsuite/etc/passwd.in b/testsuite/etc/passwd.in
+index c4e471b09..b13a75238 100644
+--- a/testsuite/etc/passwd.in
++++ b/testsuite/etc/passwd.in
+@@ -1 +1 @@
+-user:abld/G2Q2Le2w:1000:1000:Test User:$MU_SPOOL_DIR:/bin/sh
++user:$MU_PASSWD_HASH:1000:1000:Test User:$MU_SPOOL_DIR:/bin/sh
+diff --git a/testsuite/lib/mailutils.exp b/testsuite/lib/mailutils.exp
+index e4d45c85b..725ccf259 100644
+--- a/testsuite/lib/mailutils.exp
++++ b/testsuite/lib/mailutils.exp
+@@ -39,6 +39,7 @@ proc mu_copy_file {src dst} {
+     global MU_FOLDER_DIR
+     global MU_RC_DIR 
+     global MU_DATA_DIR
++    global MU_PASSWD_HASH
+     
+     set input [open $src r]
+     set output [open $dst w]
+-- 
+2.39.2
+
diff --git a/pkgs/by-name/ma/mailutils/fix-build-mb-len-max.patch b/pkgs/by-name/ma/mailutils/fix-build-mb-len-max.patch
new file mode 100644
index 000000000000..b28dfc5d99ca
--- /dev/null
+++ b/pkgs/by-name/ma/mailutils/fix-build-mb-len-max.patch
@@ -0,0 +1,14 @@
+diff --git a/frm/frm.h b/frm/frm.h
+index 178b87d54..7931faada 100644
+--- a/frm/frm.h
++++ b/frm/frm.h
+@@ -34,6 +34,9 @@
+ #ifdef HAVE_ICONV_H
+ # include <iconv.h>
+ #endif
++#ifdef HAVE_LIMITS_H
++# include <limits.h>
++#endif
+ #ifndef MB_LEN_MAX
+ # define MB_LEN_MAX 4
+ #endif
diff --git a/pkgs/by-name/ma/mailutils/package.nix b/pkgs/by-name/ma/mailutils/package.nix
new file mode 100644
index 000000000000..41ba0f19a981
--- /dev/null
+++ b/pkgs/by-name/ma/mailutils/package.nix
@@ -0,0 +1,154 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  autoreconfHook,
+  dejagnu,
+  gettext,
+  gnum4,
+  pkg-config,
+  texinfo,
+  fribidi,
+  gdbm,
+  gnutls,
+  gss,
+  guile,
+  libmysqlclient,
+  mailcap,
+  nettools,
+  pam,
+  readline,
+  ncurses,
+  python3,
+  gsasl,
+  system-sendmail,
+  libxcrypt,
+  mkpasswd,
+
+  pythonSupport ? true,
+  guileSupport ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mailutils";
+  version = "3.19";
+
+  src = fetchurl {
+    url = "mirror://gnu/mailutils/mailutils-${finalAttrs.version}.tar.xz";
+    hash = "sha256-UCMNIANsW4rYyWsNmWF38fEz+6THx+O0YtOe6zCEn0U=";
+  };
+
+  separateDebugInfo = true;
+
+  postPatch = ''
+    sed -i -e '/chown root:mail/d' \
+           -e 's/chmod [24]755/chmod 0755/' \
+      */Makefile{.in,.am}
+    sed -i 's:/usr/lib/mysql:${libmysqlclient}/lib/mysql:' configure.ac
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gettext
+    gnum4
+    pkg-config
+    texinfo
+  ];
+
+  buildInputs =
+    [
+      fribidi
+      gdbm
+      gnutls
+      gss
+      libmysqlclient
+      mailcap
+      ncurses
+      pam
+      readline
+      gsasl
+      libxcrypt
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ nettools ]
+    ++ lib.optionals pythonSupport [ python3 ]
+    ++ lib.optionals guileSupport [ guile ];
+
+  patches = [
+    ./fix-build-mb-len-max.patch
+    ./path-to-cat.patch
+    # Fix cross-compilation
+    # https://lists.gnu.org/archive/html/bug-mailutils/2020-11/msg00038.html
+    (fetchpatch {
+      url = "https://lists.gnu.org/archive/html/bug-mailutils/2020-11/txtiNjqcNpqOk.txt";
+      hash = "sha256-2rhuopBANngq/PRCboIr+ewdawr8472cYwiLjtHCHz4=";
+    })
+    # Avoid hardeningDisable = [ "format" ]; - this patch is from the project's master branch and can be removed at the next version
+    (fetchpatch {
+      url = "https://cgit.git.savannah.gnu.org/cgit/mailutils.git/patch/?id=9379ec9e25ae6bdbd3d6f5ef9930ac2176d2efe7";
+      hash = "sha256-00R1DLMDPsvz3R6UgRO1ZvgMNCiHYS3lfjqAC9VD+Y4=";
+    })
+    # https://github.com/NixOS/nixpkgs/issues/223967
+    # https://lists.gnu.org/archive/html/bug-mailutils/2023-04/msg00000.html
+    ./don-t-use-descrypt-password-in-the-test-suite.patch
+  ];
+
+  enableParallelBuilding = true;
+  strictDeps = true;
+
+  configureFlags =
+    [
+      "--sysconfdir=/etc"
+      "--with-gssapi"
+      "--with-gsasl"
+      "--with-mysql"
+      "--with-path-sendmail=${system-sendmail}/bin/sendmail"
+      "--with-mail-rc=/etc/mail.rc"
+      "DEFAULT_CUPS_CONFDIR=${mailcap}/etc" # provides mime.types to mimeview
+    ]
+    ++ lib.optional (!pythonSupport) "--without-python"
+    ++ lib.optional (!guileSupport) "--without-guile";
+
+  nativeCheckInputs = [
+    dejagnu
+    mkpasswd
+  ];
+
+  doCheck = !stdenv.hostPlatform.isDarwin; # ERROR: All 46 tests were run, 46 failed unexpectedly.
+
+  meta = {
+    description = "Rich and powerful protocol-independent mail framework";
+
+    longDescription = ''
+      GNU Mailutils is a rich and powerful protocol-independent mail
+      framework.  It contains a series of useful mail libraries, clients, and
+      servers.  These are the primary mail utilities for the GNU system.  The
+      central library is capable of handling electronic mail in various
+      mailbox formats and protocols, both local and remote.  Specifically,
+      this project contains a POP3 server, an IMAP4 server, and a Sieve mail
+      filter.  It also provides a POSIX `mailx' client, and a collection of
+      other handy tools.
+
+      The GNU Mailutils libraries supply an ample set of primitives for
+      handling electronic mail in programs written in C, C++, Python or
+      Scheme.
+
+      The utilities provided by Mailutils include imap4d and pop3d mail
+      servers, mail reporting utility comsatd, mail filtering program sieve,
+      and an implementation of MH message handling system.
+    '';
+
+    license = with lib.licenses; [
+      lgpl3Plus # libraries
+      gpl3Plus # tools
+    ];
+
+    maintainers = with lib.maintainers; [ orivej ];
+
+    homepage = "https://www.gnu.org/software/mailutils/";
+    changelog = "https://git.savannah.gnu.org/cgit/mailutils.git/tree/NEWS";
+
+    # Some of the dependencies fail to build on {cyg,dar}win.
+    platforms = lib.platforms.gnu ++ lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/ma/mailutils/path-to-cat.patch b/pkgs/by-name/ma/mailutils/path-to-cat.patch
new file mode 100644
index 000000000000..698ee08f340f
--- /dev/null
+++ b/pkgs/by-name/ma/mailutils/path-to-cat.patch
@@ -0,0 +1,52 @@
+diff --git a/mh/show.c b/mh/show.c
+index a43afe10c..6985386ec 100644
+--- a/mh/show.c
++++ b/mh/show.c
+@@ -254,7 +254,7 @@ main (int argc, char **argv)
+   */
+ 
+   if (!use_showproc)
+-    showproc = "/bin/cat";
++    showproc = "cat";
+   else
+     showproc = mh_global_profile_get ("showproc", NULL);
+ 
+diff --git a/mh/tests/mhparam.at b/mh/tests/mhparam.at
+index 54b7fc06a..3abd5bf9b 100644
+--- a/mh/tests/mhparam.at
++++ b/mh/tests/mhparam.at
+@@ -28,7 +28,7 @@ mhparam -all | tr '\t' ' ' | sed 's/^Path:.*/Path: Mail/;s/^mhetcdir:.*/mhetcdir
+ [0],
+ [Path: Mail
+ mhetcdir: dir
+-moreproc: /bin/cat
++moreproc: cat
+ Sequence-Negation: not
+ Draft-Folder: Mail/drafts
+ Aliasfile: .mh_aliases
+diff --git a/mh/tests/testsuite.at b/mh/tests/testsuite.at
+index c6820843c..6675a4a9c 100644
+--- a/mh/tests/testsuite.at
++++ b/mh/tests/testsuite.at
+@@ -25,7 +25,7 @@ export MH
+ cat > $MH <<EOT
+ Path: $HOME/Mail
+ mhetcdir: $abs_top_srcdir/mh/etc
+-moreproc: /bin/cat
++moreproc: cat
+ EOT
+ MTSTAILOR=$HOME/mtstailor
+ export MTSTAILOR
+diff --git a/testsuite/lib/mailutils.exp b/testsuite/lib/mailutils.exp
+index d4691d922..c1b056933 100644
+--- a/testsuite/lib/mailutils.exp
++++ b/testsuite/lib/mailutils.exp
+@@ -728,7 +728,7 @@ proc mu_test_file {args} {
+         set pattern [lrange $args 1 end]
+     }
+     
+-    set res [remote_spawn host "/bin/cat $filename"]
++    set res [remote_spawn host "cat $filename"]
+     if { $res < 0 || $res == "" } {
+ 	perror "Reading $filename failed."
+ 	return 1;
diff --git a/pkgs/tools/networking/mailutils/default.nix b/pkgs/tools/networking/mailutils/default.nix
deleted file mode 100644
index 41ba0f19a981..000000000000
--- a/pkgs/tools/networking/mailutils/default.nix
+++ /dev/null
@@ -1,154 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  autoreconfHook,
-  dejagnu,
-  gettext,
-  gnum4,
-  pkg-config,
-  texinfo,
-  fribidi,
-  gdbm,
-  gnutls,
-  gss,
-  guile,
-  libmysqlclient,
-  mailcap,
-  nettools,
-  pam,
-  readline,
-  ncurses,
-  python3,
-  gsasl,
-  system-sendmail,
-  libxcrypt,
-  mkpasswd,
-
-  pythonSupport ? true,
-  guileSupport ? true,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mailutils";
-  version = "3.19";
-
-  src = fetchurl {
-    url = "mirror://gnu/mailutils/mailutils-${finalAttrs.version}.tar.xz";
-    hash = "sha256-UCMNIANsW4rYyWsNmWF38fEz+6THx+O0YtOe6zCEn0U=";
-  };
-
-  separateDebugInfo = true;
-
-  postPatch = ''
-    sed -i -e '/chown root:mail/d' \
-           -e 's/chmod [24]755/chmod 0755/' \
-      */Makefile{.in,.am}
-    sed -i 's:/usr/lib/mysql:${libmysqlclient}/lib/mysql:' configure.ac
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-    gettext
-    gnum4
-    pkg-config
-    texinfo
-  ];
-
-  buildInputs =
-    [
-      fribidi
-      gdbm
-      gnutls
-      gss
-      libmysqlclient
-      mailcap
-      ncurses
-      pam
-      readline
-      gsasl
-      libxcrypt
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ nettools ]
-    ++ lib.optionals pythonSupport [ python3 ]
-    ++ lib.optionals guileSupport [ guile ];
-
-  patches = [
-    ./fix-build-mb-len-max.patch
-    ./path-to-cat.patch
-    # Fix cross-compilation
-    # https://lists.gnu.org/archive/html/bug-mailutils/2020-11/msg00038.html
-    (fetchpatch {
-      url = "https://lists.gnu.org/archive/html/bug-mailutils/2020-11/txtiNjqcNpqOk.txt";
-      hash = "sha256-2rhuopBANngq/PRCboIr+ewdawr8472cYwiLjtHCHz4=";
-    })
-    # Avoid hardeningDisable = [ "format" ]; - this patch is from the project's master branch and can be removed at the next version
-    (fetchpatch {
-      url = "https://cgit.git.savannah.gnu.org/cgit/mailutils.git/patch/?id=9379ec9e25ae6bdbd3d6f5ef9930ac2176d2efe7";
-      hash = "sha256-00R1DLMDPsvz3R6UgRO1ZvgMNCiHYS3lfjqAC9VD+Y4=";
-    })
-    # https://github.com/NixOS/nixpkgs/issues/223967
-    # https://lists.gnu.org/archive/html/bug-mailutils/2023-04/msg00000.html
-    ./don-t-use-descrypt-password-in-the-test-suite.patch
-  ];
-
-  enableParallelBuilding = true;
-  strictDeps = true;
-
-  configureFlags =
-    [
-      "--sysconfdir=/etc"
-      "--with-gssapi"
-      "--with-gsasl"
-      "--with-mysql"
-      "--with-path-sendmail=${system-sendmail}/bin/sendmail"
-      "--with-mail-rc=/etc/mail.rc"
-      "DEFAULT_CUPS_CONFDIR=${mailcap}/etc" # provides mime.types to mimeview
-    ]
-    ++ lib.optional (!pythonSupport) "--without-python"
-    ++ lib.optional (!guileSupport) "--without-guile";
-
-  nativeCheckInputs = [
-    dejagnu
-    mkpasswd
-  ];
-
-  doCheck = !stdenv.hostPlatform.isDarwin; # ERROR: All 46 tests were run, 46 failed unexpectedly.
-
-  meta = {
-    description = "Rich and powerful protocol-independent mail framework";
-
-    longDescription = ''
-      GNU Mailutils is a rich and powerful protocol-independent mail
-      framework.  It contains a series of useful mail libraries, clients, and
-      servers.  These are the primary mail utilities for the GNU system.  The
-      central library is capable of handling electronic mail in various
-      mailbox formats and protocols, both local and remote.  Specifically,
-      this project contains a POP3 server, an IMAP4 server, and a Sieve mail
-      filter.  It also provides a POSIX `mailx' client, and a collection of
-      other handy tools.
-
-      The GNU Mailutils libraries supply an ample set of primitives for
-      handling electronic mail in programs written in C, C++, Python or
-      Scheme.
-
-      The utilities provided by Mailutils include imap4d and pop3d mail
-      servers, mail reporting utility comsatd, mail filtering program sieve,
-      and an implementation of MH message handling system.
-    '';
-
-    license = with lib.licenses; [
-      lgpl3Plus # libraries
-      gpl3Plus # tools
-    ];
-
-    maintainers = with lib.maintainers; [ orivej ];
-
-    homepage = "https://www.gnu.org/software/mailutils/";
-    changelog = "https://git.savannah.gnu.org/cgit/mailutils.git/tree/NEWS";
-
-    # Some of the dependencies fail to build on {cyg,dar}win.
-    platforms = lib.platforms.gnu ++ lib.platforms.unix;
-  };
-})
diff --git a/pkgs/tools/networking/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch b/pkgs/tools/networking/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch
deleted file mode 100644
index ac85496018ad..000000000000
--- a/pkgs/tools/networking/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch
+++ /dev/null
@@ -1,59 +0,0 @@
-From 59a1abfa7b339bccfc228f38cc791cdacf4010d4 Mon Sep 17 00:00:00 2001
-From: Michal Sojka <michal.sojka@cvut.cz>
-Date: Sat, 1 Apr 2023 10:59:00 +0200
-Subject: [PATCH] Don't use descrypt password in the test suite
-
-The descrypt method is not considered strong and some
-distributions (like NixOS) start compiling libxcrypt without it [1].
-
-To start using different hash methods, it is not sufficient to replace
-the password hash in testsuite/etc/passwd.in, because differently
-hashed passwords contain '$' characters (e.g.
-$y$j9T$lP8UWS9GZ4zfeTVDpmtbr1$dVozXOvWQXLQyhWGX7YyW8TIQTg8EfQLUzYPp3WCWo9)
-and the test suite replaces '$'-starting strings with values of the
-corresponding variables. Since I've not found a way to escape dollars
-for TCL's subst function, we do not hardcode the passwd hash directly
-to the file, but generate it dynamically and replace it in the file
-via a variable.
-
-[1]: https://github.com/NixOS/nixpkgs/pull/220557
----
- pop3d/testsuite/lib/pop3d.exp | 1 +
- testsuite/etc/passwd.in       | 2 +-
- testsuite/lib/mailutils.exp   | 1 +
- 3 files changed, 3 insertions(+), 1 deletion(-)
-
-diff --git a/pop3d/testsuite/lib/pop3d.exp b/pop3d/testsuite/lib/pop3d.exp
-index 930861d8a..3b67844d2 100644
---- a/pop3d/testsuite/lib/pop3d.exp
-+++ b/pop3d/testsuite/lib/pop3d.exp
-@@ -26,6 +26,7 @@ if ![mu_check_capability ENABLE_VIRTUAL_DOMAINS] {
- }
- 
- set POP3D_ETC_DIR "$MU_DATA_DIR/etc"
-+set MU_PASSWD_HASH [exec mkpasswd --method=yescrypt guessme]
- mu_makespool "$MU_RC_DIR" "$POP3D_ETC_DIR"
- mu_create_config pop3d
- 
-diff --git a/testsuite/etc/passwd.in b/testsuite/etc/passwd.in
-index c4e471b09..b13a75238 100644
---- a/testsuite/etc/passwd.in
-+++ b/testsuite/etc/passwd.in
-@@ -1 +1 @@
--user:abld/G2Q2Le2w:1000:1000:Test User:$MU_SPOOL_DIR:/bin/sh
-+user:$MU_PASSWD_HASH:1000:1000:Test User:$MU_SPOOL_DIR:/bin/sh
-diff --git a/testsuite/lib/mailutils.exp b/testsuite/lib/mailutils.exp
-index e4d45c85b..725ccf259 100644
---- a/testsuite/lib/mailutils.exp
-+++ b/testsuite/lib/mailutils.exp
-@@ -39,6 +39,7 @@ proc mu_copy_file {src dst} {
-     global MU_FOLDER_DIR
-     global MU_RC_DIR 
-     global MU_DATA_DIR
-+    global MU_PASSWD_HASH
-     
-     set input [open $src r]
-     set output [open $dst w]
--- 
-2.39.2
-
diff --git a/pkgs/tools/networking/mailutils/fix-build-mb-len-max.patch b/pkgs/tools/networking/mailutils/fix-build-mb-len-max.patch
deleted file mode 100644
index b28dfc5d99ca..000000000000
--- a/pkgs/tools/networking/mailutils/fix-build-mb-len-max.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/frm/frm.h b/frm/frm.h
-index 178b87d54..7931faada 100644
---- a/frm/frm.h
-+++ b/frm/frm.h
-@@ -34,6 +34,9 @@
- #ifdef HAVE_ICONV_H
- # include <iconv.h>
- #endif
-+#ifdef HAVE_LIMITS_H
-+# include <limits.h>
-+#endif
- #ifndef MB_LEN_MAX
- # define MB_LEN_MAX 4
- #endif
diff --git a/pkgs/tools/networking/mailutils/path-to-cat.patch b/pkgs/tools/networking/mailutils/path-to-cat.patch
deleted file mode 100644
index 698ee08f340f..000000000000
--- a/pkgs/tools/networking/mailutils/path-to-cat.patch
+++ /dev/null
@@ -1,52 +0,0 @@
-diff --git a/mh/show.c b/mh/show.c
-index a43afe10c..6985386ec 100644
---- a/mh/show.c
-+++ b/mh/show.c
-@@ -254,7 +254,7 @@ main (int argc, char **argv)
-   */
- 
-   if (!use_showproc)
--    showproc = "/bin/cat";
-+    showproc = "cat";
-   else
-     showproc = mh_global_profile_get ("showproc", NULL);
- 
-diff --git a/mh/tests/mhparam.at b/mh/tests/mhparam.at
-index 54b7fc06a..3abd5bf9b 100644
---- a/mh/tests/mhparam.at
-+++ b/mh/tests/mhparam.at
-@@ -28,7 +28,7 @@ mhparam -all | tr '\t' ' ' | sed 's/^Path:.*/Path: Mail/;s/^mhetcdir:.*/mhetcdir
- [0],
- [Path: Mail
- mhetcdir: dir
--moreproc: /bin/cat
-+moreproc: cat
- Sequence-Negation: not
- Draft-Folder: Mail/drafts
- Aliasfile: .mh_aliases
-diff --git a/mh/tests/testsuite.at b/mh/tests/testsuite.at
-index c6820843c..6675a4a9c 100644
---- a/mh/tests/testsuite.at
-+++ b/mh/tests/testsuite.at
-@@ -25,7 +25,7 @@ export MH
- cat > $MH <<EOT
- Path: $HOME/Mail
- mhetcdir: $abs_top_srcdir/mh/etc
--moreproc: /bin/cat
-+moreproc: cat
- EOT
- MTSTAILOR=$HOME/mtstailor
- export MTSTAILOR
-diff --git a/testsuite/lib/mailutils.exp b/testsuite/lib/mailutils.exp
-index d4691d922..c1b056933 100644
---- a/testsuite/lib/mailutils.exp
-+++ b/testsuite/lib/mailutils.exp
-@@ -728,7 +728,7 @@ proc mu_test_file {args} {
-         set pattern [lrange $args 1 end]
-     }
-     
--    set res [remote_spawn host "/bin/cat $filename"]
-+    set res [remote_spawn host "cat $filename"]
-     if { $res < 0 || $res == "" } {
- 	perror "Reading $filename failed."
- 	return 1;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dca4fdcf1f12..f17eacc508fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3749,8 +3749,6 @@ with pkgs;
     libtool = if stdenv.hostPlatform.isDarwin then cctools else libtool;
   };
 
-  mailutils = callPackage ../tools/networking/mailutils { };
-
   man = man-db;
 
   mangohud = callPackage ../tools/graphics/mangohud {
