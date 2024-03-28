From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] gettext: migrate to by-name
Date: Thu, 28 Mar 2024 03:55:07 +0000
Message-ID: <299647.patch.cbcc006e704a@nixpkgs.nixlore.dev>
In-Reply-To: <299647@nixpkgs.nixlore.dev>
References: <299647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299647/commits/cbcc006e704ae9bcdc07d4f32e8c4db0bb65c507
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...msginit-Do-not-use-POT-Creation-Date.patch |  32 ++++++
 pkgs/by-name/ge/gettext/absolute-paths.diff   |  21 ++++
 pkgs/by-name/ge/gettext/gettext-setup-hook.sh |  17 +++
 pkgs/by-name/ge/gettext/package.nix           | 108 ++++++++++++++++++
 ...msginit-Do-not-use-POT-Creation-Date.patch |  32 ------
 .../libraries/gettext/absolute-paths.diff     |  21 ----
 .../development/libraries/gettext/default.nix | 108 ------------------
 .../libraries/gettext/gettext-setup-hook.sh   |  17 ---
 pkgs/top-level/all-packages.nix               |   2 -
 9 files changed, 178 insertions(+), 180 deletions(-)
 create mode 100644 pkgs/by-name/ge/gettext/0001-msginit-Do-not-use-POT-Creation-Date.patch
 create mode 100644 pkgs/by-name/ge/gettext/absolute-paths.diff
 create mode 100644 pkgs/by-name/ge/gettext/gettext-setup-hook.sh
 create mode 100644 pkgs/by-name/ge/gettext/package.nix
 delete mode 100644 pkgs/development/libraries/gettext/0001-msginit-Do-not-use-POT-Creation-Date.patch
 delete mode 100644 pkgs/development/libraries/gettext/absolute-paths.diff
 delete mode 100644 pkgs/development/libraries/gettext/default.nix
 delete mode 100644 pkgs/development/libraries/gettext/gettext-setup-hook.sh

diff --git a/pkgs/by-name/ge/gettext/0001-msginit-Do-not-use-POT-Creation-Date.patch b/pkgs/by-name/ge/gettext/0001-msginit-Do-not-use-POT-Creation-Date.patch
new file mode 100644
index 000000000000..eea9dc6e0378
--- /dev/null
+++ b/pkgs/by-name/ge/gettext/0001-msginit-Do-not-use-POT-Creation-Date.patch
@@ -0,0 +1,32 @@
+From 1e000ca711886055176a2f90197a383d09de0e67 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Miguel=20=C3=81ngel=20Arruga=20Vivas?=
+ <rosen644835@gmail.com>
+Date: Fri, 18 Dec 2020 14:19:36 +0100
+Subject: [PATCH] msginit: Do not use POT-Creation-Date.
+
+* gettext-tools/src/msginit.c (po_revision_date): Do not use
+POT-Creation-Date when the file is automatically generated.
+---
+ gettext-tools/src/msginit.c | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/gettext-tools/src/msginit.c b/gettext-tools/src/msginit.c
+index 8ca9a3b77..06e0e7195 100644
+--- a/gettext-tools/src/msginit.c
++++ b/gettext-tools/src/msginit.c
+@@ -1075,9 +1075,9 @@ static const char *
+ po_revision_date (const char *header)
+ {
+   if (no_translator)
+-    /* Because the PO file is automatically generated, we use the
+-       POT-Creation-Date, not the current time.  */
+-    return get_field (header, "POT-Creation-Date");
++    /* Because the PO file is automatically generated, we don't
++       generate PO-Revision-Date field.  */
++    return NULL;
+   else
+     {
+       /* Assume the translator will modify the PO file now.  */
+-- 
+2.29.2
+
diff --git a/pkgs/by-name/ge/gettext/absolute-paths.diff b/pkgs/by-name/ge/gettext/absolute-paths.diff
new file mode 100644
index 000000000000..af37f61a9a41
--- /dev/null
+++ b/pkgs/by-name/ge/gettext/absolute-paths.diff
@@ -0,0 +1,21 @@
+diff --git a/gettext-runtime/src/gettext.sh.in b/gettext-runtime/src/gettext.sh.in
+index 1dfa3bb..d6ef8a8 100644
+--- a/gettext-runtime/src/gettext.sh.in
++++ b/gettext-runtime/src/gettext.sh.in
+@@ -86,14 +86,14 @@ fi
+ # looks up the translation of MSGID and substitutes shell variables in the
+ # result.
+ eval_gettext () {
+-  gettext "$1" | (export PATH `envsubst --variables "$1"`; envsubst "$1")
++  @out@/bin/gettext "$1" | (export PATH `@out@/bin/envsubst --variables "$1"`; @out@/bin/envsubst "$1")
+ }
+ 
+ # eval_ngettext MSGID MSGID-PLURAL COUNT
+ # looks up the translation of MSGID / MSGID-PLURAL for COUNT and substitutes
+ # shell variables in the result.
+ eval_ngettext () {
+-  ngettext "$1" "$2" "$3" | (export PATH `envsubst --variables "$1 $2"`; envsubst "$1 $2")
++  @out@/bin/ngettext "$1" "$2" "$3" | (export PATH `@out@/bin/envsubst --variables "$1 $2"`; @out@/bin/envsubst "$1 $2")
+ }
+ 
+ # Note: This use of envsubst is much safer than using the shell built-in 'eval'
diff --git a/pkgs/by-name/ge/gettext/gettext-setup-hook.sh b/pkgs/by-name/ge/gettext/gettext-setup-hook.sh
new file mode 100644
index 000000000000..5cc9655a89bc
--- /dev/null
+++ b/pkgs/by-name/ge/gettext/gettext-setup-hook.sh
@@ -0,0 +1,17 @@
+gettextDataDirsHook() {
+    # See pkgs/build-support/setup-hooks/role.bash
+    getHostRoleEnvHook
+    if [ -d "$1/share/gettext" ]; then
+        addToSearchPath "GETTEXTDATADIRS${role_post}" "$1/share/gettext"
+    fi
+}
+
+addEnvHooks "$hostOffset" gettextDataDirsHook
+
+# libintl must be listed in load flags on non-Glibc
+# it doesn't hurt to have it in Glibc either though
+if [ -n "@gettextNeedsLdflags@" -a -z "${dontAddExtraLibs-}" ]; then
+    # See pkgs/build-support/setup-hooks/role.bash
+    getHostRole
+    export NIX_LDFLAGS${role_post}+=" -lintl"
+fi
diff --git a/pkgs/by-name/ge/gettext/package.nix b/pkgs/by-name/ge/gettext/package.nix
new file mode 100644
index 000000000000..8f0b277a73c4
--- /dev/null
+++ b/pkgs/by-name/ge/gettext/package.nix
@@ -0,0 +1,108 @@
+{ stdenv, lib, fetchurl, libiconv, xz, bash
+}:
+
+# Note: this package is used for bootstrapping fetchurl, and thus
+# cannot use fetchpatch! All mutable patches (generated by GitHub or
+# cgit) that are needed here should be included directly in Nixpkgs as
+# files.
+
+stdenv.mkDerivation rec {
+  pname = "gettext";
+  version = "0.21.1";
+
+  src = fetchurl {
+    url = "mirror://gnu/gettext/${pname}-${version}.tar.gz";
+    sha256 = "sha256-6MNlDh2M7odcTzVWQjgsHfgwWL1aEe6FVcDPJ21kbUU=";
+  };
+  patches = [
+    ./absolute-paths.diff
+    # fix reproducibile output, in particular in the grub2 build
+    # https://savannah.gnu.org/bugs/index.php?59658
+    ./0001-msginit-Do-not-use-POT-Creation-Date.patch
+  ];
+
+  outputs = [ "out" "man" "doc" "info" ];
+
+  hardeningDisable = [ "format" ];
+
+  LDFLAGS = lib.optionalString stdenv.isSunOS "-lm -lmd -lmp -luutil -lnvpair -lnsl -lidmap -lavl -lsec";
+
+  configureFlags = [
+     "--disable-csharp" "--with-xz"
+  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    # On cross building, gettext supposes that the wchar.h from libc
+    # does not fulfill gettext needs, so it tries to work with its
+    # own wchar.h file, which does not cope well with the system's
+    # wchar.h and stddef.h (gcc-4.3 - glibc-2.9)
+    "gl_cv_func_wcwidth_works=yes"
+  ];
+
+  postPatch = ''
+   substituteAllInPlace gettext-runtime/src/gettext.sh.in
+   substituteInPlace gettext-tools/projects/KDE/trigger --replace "/bin/pwd" pwd
+   substituteInPlace gettext-tools/projects/GNOME/trigger --replace "/bin/pwd" pwd
+   substituteInPlace gettext-tools/src/project-id --replace "/bin/pwd" pwd
+  '' + lib.optionalString stdenv.hostPlatform.isCygwin ''
+    sed -i -e "s/\(cldr_plurals_LDADD = \)/\\1..\/gnulib-lib\/libxml_rpl.la /" gettext-tools/src/Makefile.in
+    sed -i -e "s/\(libgettextsrc_la_LDFLAGS = \)/\\1..\/gnulib-lib\/libxml_rpl.la /" gettext-tools/src/Makefile.in
+  '' + lib.optionalString stdenv.hostPlatform.isMinGW ''
+    sed -i "s/@GNULIB_CLOSE@/1/" */*/unistd.in.h
+  '';
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    xz
+    xz.bin
+  ];
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isMinGW) [
+    bash
+  ]
+  ++ lib.optionals (!stdenv.isLinux && !stdenv.hostPlatform.isCygwin) [
+    # HACK, see #10874 (and 14664)
+    libiconv
+  ];
+
+  setupHooks = [
+    ../../../build-support/setup-hooks/role.bash
+    ./gettext-setup-hook.sh
+  ];
+  env = {
+    gettextNeedsLdflags = stdenv.hostPlatform.libc != "glibc" && !stdenv.hostPlatform.isMusl;
+  };
+
+  enableParallelBuilding = true;
+  enableParallelChecking = false; # fails sometimes
+
+  meta = with lib; {
+    description = "Well integrated set of translation tools and documentation";
+
+    longDescription = ''
+      Usually, programs are written and documented in English, and use
+      English at execution time for interacting with users.  Using a common
+      language is quite handy for communication between developers,
+      maintainers and users from all countries.  On the other hand, most
+      people are less comfortable with English than with their own native
+      language, and would rather be using their mother tongue for day to
+      day's work, as far as possible.  Many would simply love seeing their
+      computer screen showing a lot less of English, and far more of their
+      own language.
+
+      GNU `gettext` is an important step for the GNU Translation Project, as
+      it is an asset on which we may build many other steps. This package
+      offers to programmers, translators, and even users, a well integrated
+      set of tools and documentation. Specifically, the GNU `gettext`
+      utilities are a set of tools that provides a framework to help other
+      GNU packages produce multi-lingual messages.
+    '';
+
+    homepage = "https://www.gnu.org/software/gettext/";
+
+    maintainers = with maintainers; [ zimbatm vrthra ];
+    license = licenses.gpl2Plus;
+    platforms = platforms.all;
+  };
+}
+
+// lib.optionalAttrs stdenv.isDarwin {
+  makeFlags = [ "CFLAGS=-D_FORTIFY_SOURCE=0" ];
+}
diff --git a/pkgs/development/libraries/gettext/0001-msginit-Do-not-use-POT-Creation-Date.patch b/pkgs/development/libraries/gettext/0001-msginit-Do-not-use-POT-Creation-Date.patch
deleted file mode 100644
index eea9dc6e0378..000000000000
--- a/pkgs/development/libraries/gettext/0001-msginit-Do-not-use-POT-Creation-Date.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From 1e000ca711886055176a2f90197a383d09de0e67 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Miguel=20=C3=81ngel=20Arruga=20Vivas?=
- <rosen644835@gmail.com>
-Date: Fri, 18 Dec 2020 14:19:36 +0100
-Subject: [PATCH] msginit: Do not use POT-Creation-Date.
-
-* gettext-tools/src/msginit.c (po_revision_date): Do not use
-POT-Creation-Date when the file is automatically generated.
----
- gettext-tools/src/msginit.c | 6 +++---
- 1 file changed, 3 insertions(+), 3 deletions(-)
-
-diff --git a/gettext-tools/src/msginit.c b/gettext-tools/src/msginit.c
-index 8ca9a3b77..06e0e7195 100644
---- a/gettext-tools/src/msginit.c
-+++ b/gettext-tools/src/msginit.c
-@@ -1075,9 +1075,9 @@ static const char *
- po_revision_date (const char *header)
- {
-   if (no_translator)
--    /* Because the PO file is automatically generated, we use the
--       POT-Creation-Date, not the current time.  */
--    return get_field (header, "POT-Creation-Date");
-+    /* Because the PO file is automatically generated, we don't
-+       generate PO-Revision-Date field.  */
-+    return NULL;
-   else
-     {
-       /* Assume the translator will modify the PO file now.  */
--- 
-2.29.2
-
diff --git a/pkgs/development/libraries/gettext/absolute-paths.diff b/pkgs/development/libraries/gettext/absolute-paths.diff
deleted file mode 100644
index af37f61a9a41..000000000000
--- a/pkgs/development/libraries/gettext/absolute-paths.diff
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/gettext-runtime/src/gettext.sh.in b/gettext-runtime/src/gettext.sh.in
-index 1dfa3bb..d6ef8a8 100644
---- a/gettext-runtime/src/gettext.sh.in
-+++ b/gettext-runtime/src/gettext.sh.in
-@@ -86,14 +86,14 @@ fi
- # looks up the translation of MSGID and substitutes shell variables in the
- # result.
- eval_gettext () {
--  gettext "$1" | (export PATH `envsubst --variables "$1"`; envsubst "$1")
-+  @out@/bin/gettext "$1" | (export PATH `@out@/bin/envsubst --variables "$1"`; @out@/bin/envsubst "$1")
- }
- 
- # eval_ngettext MSGID MSGID-PLURAL COUNT
- # looks up the translation of MSGID / MSGID-PLURAL for COUNT and substitutes
- # shell variables in the result.
- eval_ngettext () {
--  ngettext "$1" "$2" "$3" | (export PATH `envsubst --variables "$1 $2"`; envsubst "$1 $2")
-+  @out@/bin/ngettext "$1" "$2" "$3" | (export PATH `@out@/bin/envsubst --variables "$1 $2"`; @out@/bin/envsubst "$1 $2")
- }
- 
- # Note: This use of envsubst is much safer than using the shell built-in 'eval'
diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
deleted file mode 100644
index 8f0b277a73c4..000000000000
--- a/pkgs/development/libraries/gettext/default.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{ stdenv, lib, fetchurl, libiconv, xz, bash
-}:
-
-# Note: this package is used for bootstrapping fetchurl, and thus
-# cannot use fetchpatch! All mutable patches (generated by GitHub or
-# cgit) that are needed here should be included directly in Nixpkgs as
-# files.
-
-stdenv.mkDerivation rec {
-  pname = "gettext";
-  version = "0.21.1";
-
-  src = fetchurl {
-    url = "mirror://gnu/gettext/${pname}-${version}.tar.gz";
-    sha256 = "sha256-6MNlDh2M7odcTzVWQjgsHfgwWL1aEe6FVcDPJ21kbUU=";
-  };
-  patches = [
-    ./absolute-paths.diff
-    # fix reproducibile output, in particular in the grub2 build
-    # https://savannah.gnu.org/bugs/index.php?59658
-    ./0001-msginit-Do-not-use-POT-Creation-Date.patch
-  ];
-
-  outputs = [ "out" "man" "doc" "info" ];
-
-  hardeningDisable = [ "format" ];
-
-  LDFLAGS = lib.optionalString stdenv.isSunOS "-lm -lmd -lmp -luutil -lnvpair -lnsl -lidmap -lavl -lsec";
-
-  configureFlags = [
-     "--disable-csharp" "--with-xz"
-  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    # On cross building, gettext supposes that the wchar.h from libc
-    # does not fulfill gettext needs, so it tries to work with its
-    # own wchar.h file, which does not cope well with the system's
-    # wchar.h and stddef.h (gcc-4.3 - glibc-2.9)
-    "gl_cv_func_wcwidth_works=yes"
-  ];
-
-  postPatch = ''
-   substituteAllInPlace gettext-runtime/src/gettext.sh.in
-   substituteInPlace gettext-tools/projects/KDE/trigger --replace "/bin/pwd" pwd
-   substituteInPlace gettext-tools/projects/GNOME/trigger --replace "/bin/pwd" pwd
-   substituteInPlace gettext-tools/src/project-id --replace "/bin/pwd" pwd
-  '' + lib.optionalString stdenv.hostPlatform.isCygwin ''
-    sed -i -e "s/\(cldr_plurals_LDADD = \)/\\1..\/gnulib-lib\/libxml_rpl.la /" gettext-tools/src/Makefile.in
-    sed -i -e "s/\(libgettextsrc_la_LDFLAGS = \)/\\1..\/gnulib-lib\/libxml_rpl.la /" gettext-tools/src/Makefile.in
-  '' + lib.optionalString stdenv.hostPlatform.isMinGW ''
-    sed -i "s/@GNULIB_CLOSE@/1/" */*/unistd.in.h
-  '';
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    xz
-    xz.bin
-  ];
-  buildInputs = lib.optionals (!stdenv.hostPlatform.isMinGW) [
-    bash
-  ]
-  ++ lib.optionals (!stdenv.isLinux && !stdenv.hostPlatform.isCygwin) [
-    # HACK, see #10874 (and 14664)
-    libiconv
-  ];
-
-  setupHooks = [
-    ../../../build-support/setup-hooks/role.bash
-    ./gettext-setup-hook.sh
-  ];
-  env = {
-    gettextNeedsLdflags = stdenv.hostPlatform.libc != "glibc" && !stdenv.hostPlatform.isMusl;
-  };
-
-  enableParallelBuilding = true;
-  enableParallelChecking = false; # fails sometimes
-
-  meta = with lib; {
-    description = "Well integrated set of translation tools and documentation";
-
-    longDescription = ''
-      Usually, programs are written and documented in English, and use
-      English at execution time for interacting with users.  Using a common
-      language is quite handy for communication between developers,
-      maintainers and users from all countries.  On the other hand, most
-      people are less comfortable with English than with their own native
-      language, and would rather be using their mother tongue for day to
-      day's work, as far as possible.  Many would simply love seeing their
-      computer screen showing a lot less of English, and far more of their
-      own language.
-
-      GNU `gettext` is an important step for the GNU Translation Project, as
-      it is an asset on which we may build many other steps. This package
-      offers to programmers, translators, and even users, a well integrated
-      set of tools and documentation. Specifically, the GNU `gettext`
-      utilities are a set of tools that provides a framework to help other
-      GNU packages produce multi-lingual messages.
-    '';
-
-    homepage = "https://www.gnu.org/software/gettext/";
-
-    maintainers = with maintainers; [ zimbatm vrthra ];
-    license = licenses.gpl2Plus;
-    platforms = platforms.all;
-  };
-}
-
-// lib.optionalAttrs stdenv.isDarwin {
-  makeFlags = [ "CFLAGS=-D_FORTIFY_SOURCE=0" ];
-}
diff --git a/pkgs/development/libraries/gettext/gettext-setup-hook.sh b/pkgs/development/libraries/gettext/gettext-setup-hook.sh
deleted file mode 100644
index 5cc9655a89bc..000000000000
--- a/pkgs/development/libraries/gettext/gettext-setup-hook.sh
+++ /dev/null
@@ -1,17 +0,0 @@
-gettextDataDirsHook() {
-    # See pkgs/build-support/setup-hooks/role.bash
-    getHostRoleEnvHook
-    if [ -d "$1/share/gettext" ]; then
-        addToSearchPath "GETTEXTDATADIRS${role_post}" "$1/share/gettext"
-    fi
-}
-
-addEnvHooks "$hostOffset" gettextDataDirsHook
-
-# libintl must be listed in load flags on non-Glibc
-# it doesn't hurt to have it in Glibc either though
-if [ -n "@gettextNeedsLdflags@" -a -z "${dontAddExtraLibs-}" ]; then
-    # See pkgs/build-support/setup-hooks/role.bash
-    getHostRole
-    export NIX_LDFLAGS${role_post}+=" -lintl"
-fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 818a3c4f5e7b..bbc66c79ec5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21117,8 +21117,6 @@ with pkgs;
   inherit (callPackages ../development/libraries/getdns { })
     getdns stubby;
 
-  gettext = callPackage ../development/libraries/gettext { };
-
   gf2x = callPackage ../development/libraries/gf2x { };
 
   gfxstream = callPackage ../development/libraries/gfxstream { };
