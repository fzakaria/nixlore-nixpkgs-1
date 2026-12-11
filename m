From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] readline{,70}: move to by-name
Date: Fri, 11 Dec 2026 20:25:06 +0000
Message-ID: <601012.patch.c0663f65c798@nixpkgs.nixlore.dev>
In-Reply-To: <601012@nixpkgs.nixlore.dev>
References: <601012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601012/commits/c0663f65c7983440ce7cabdecdca0d27a8980e50
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211202506.LJpyW3WMvrCetFMgFeoeeQlAbTS3tz17oYEZkA90Swc@z>

---
 pkgs/by-name/re/readline/7.0.nix              |  81 +++++++++++
 .../re/readline/link-against-ncurses.patch    |  18 +++
 .../re/readline/no-arch_only-6.3.patch        |  13 ++
 .../re/readline/no-arch_only-8.2.patch        |  13 ++
 pkgs/by-name/re/readline/package.nix          | 129 ++++++++++++++++++
 .../re/readline/readline-7.0-patches.nix      |   9 ++
 .../re/readline/readline-8.3-patches.nix      |   7 +
 pkgs/by-name/re/readline/update-patch-set.sh  |   1 +
 pkgs/development/libraries/readline/7.0.nix   |  81 -----------
 pkgs/development/libraries/readline/8.3.nix   | 129 ------------------
 .../readline/link-against-ncurses.patch       |  18 ---
 .../libraries/readline/no-arch_only-6.3.patch |  13 --
 .../libraries/readline/no-arch_only-8.2.patch |  13 --
 .../readline/readline-7.0-patches.nix         |   9 --
 .../readline/readline-8.3-patches.nix         |   7 -
 .../libraries/readline/update-patch-set.sh    |   1 -
 pkgs/top-level/all-packages.nix               |   4 +-
 17 files changed, 272 insertions(+), 274 deletions(-)
 create mode 100644 pkgs/by-name/re/readline/7.0.nix
 create mode 100644 pkgs/by-name/re/readline/link-against-ncurses.patch
 create mode 100644 pkgs/by-name/re/readline/no-arch_only-6.3.patch
 create mode 100644 pkgs/by-name/re/readline/no-arch_only-8.2.patch
 create mode 100644 pkgs/by-name/re/readline/package.nix
 create mode 100644 pkgs/by-name/re/readline/readline-7.0-patches.nix
 create mode 100644 pkgs/by-name/re/readline/readline-8.3-patches.nix
 create mode 120000 pkgs/by-name/re/readline/update-patch-set.sh
 delete mode 100644 pkgs/development/libraries/readline/7.0.nix
 delete mode 100644 pkgs/development/libraries/readline/8.3.nix
 delete mode 100644 pkgs/development/libraries/readline/link-against-ncurses.patch
 delete mode 100644 pkgs/development/libraries/readline/no-arch_only-6.3.patch
 delete mode 100644 pkgs/development/libraries/readline/no-arch_only-8.2.patch
 delete mode 100644 pkgs/development/libraries/readline/readline-7.0-patches.nix
 delete mode 100644 pkgs/development/libraries/readline/readline-8.3-patches.nix
 delete mode 120000 pkgs/development/libraries/readline/update-patch-set.sh

diff --git a/pkgs/by-name/re/readline/7.0.nix b/pkgs/by-name/re/readline/7.0.nix
new file mode 100644
index 000000000000..28e3ee6234aa
--- /dev/null
+++ b/pkgs/by-name/re/readline/7.0.nix
@@ -0,0 +1,81 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+  ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "readline";
+  version = "7.0p${toString (builtins.length finalAttrs.upstreamPatches)}";
+
+  src = fetchurl {
+    url = "mirror://gnu/readline/readline-${finalAttrs.meta.branch}.tar.gz";
+    hash = "sha256-dQ1DcYUob0CjaeHk9HZO2pMrlFm17JpzFig5PdPTIzQ=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+    "doc"
+    "info"
+  ];
+
+  strictDeps = true;
+  propagatedBuildInputs = [ ncurses ];
+
+  patchFlags = [ "-p0" ];
+
+  upstreamPatches = (
+    let
+      patch =
+        nr: sha256:
+        fetchurl {
+          url = "mirror://gnu/readline/readline-${finalAttrs.meta.branch}-patches/readline70-${nr}";
+          inherit sha256;
+        };
+    in
+    import ./readline-7.0-patches.nix patch
+  );
+
+  patches = [
+    ./link-against-ncurses.patch
+    ./no-arch_only-6.3.patch
+  ]
+  ++ finalAttrs.upstreamPatches;
+
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-std=gnu17";
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Library for interactive line editing";
+
+    longDescription = ''
+      The GNU Readline library provides a set of functions for use by
+      applications that allow users to edit command lines as they are
+      typed in.  Both Emacs and vi editing modes are available.  The
+      Readline library includes additional functions to maintain a
+      list of previously-entered command lines, to recall and perhaps
+      reedit those lines, and perform csh-like history expansion on
+      previous commands.
+
+      The history facilities are also placed into a separate library,
+      the History library, as part of the build process.  The History
+      library may be used without Readline in applications which
+      desire its capabilities.
+    '';
+
+    homepage = "https://savannah.gnu.org/projects/readline/";
+
+    license = lib.licenses.gpl3Plus;
+
+    maintainers = [ lib.maintainers.aleksi ];
+
+    platforms = lib.platforms.unix;
+    branch = "7.0";
+  };
+})
diff --git a/pkgs/by-name/re/readline/link-against-ncurses.patch b/pkgs/by-name/re/readline/link-against-ncurses.patch
new file mode 100644
index 000000000000..0fd0598f4650
--- /dev/null
+++ b/pkgs/by-name/re/readline/link-against-ncurses.patch
@@ -0,0 +1,18 @@
+This patch is to make sure that `libncurses' is among the `NEEDED'
+dependencies of `libreadline.so' and `libhistory.so'.
+
+Failing to do that, applications linking against Readline are
+forced to explicitly link against libncurses as well; in addition,
+this trick doesn't work when using GNU ld's `--as-needed'.
+
+--- shlib/Makefile.in	2009-01-06 18:03:22.000000000 +0100
++++ shlib/Makefile.in	2009-07-27 14:43:25.000000000 +0200
+@@ -84,7 +84,7 @@ SHOBJ_LDFLAGS = @SHOBJ_LDFLAGS@
+ SHOBJ_XLDFLAGS = @SHOBJ_XLDFLAGS@
+ SHOBJ_LIBS = @SHOBJ_LIBS@
+ 
+-SHLIB_XLDFLAGS = @LDFLAGS@ @SHLIB_XLDFLAGS@
++SHLIB_XLDFLAGS = @LDFLAGS@ @SHLIB_XLDFLAGS@ -lncurses
+ SHLIB_LIBS = @SHLIB_LIBS@
+ 
+ SHLIB_DOT = @SHLIB_DOT@
diff --git a/pkgs/by-name/re/readline/no-arch_only-6.3.patch b/pkgs/by-name/re/readline/no-arch_only-6.3.patch
new file mode 100644
index 000000000000..7c46dbad962a
--- /dev/null
+++ b/pkgs/by-name/re/readline/no-arch_only-6.3.patch
@@ -0,0 +1,13 @@
+diff -ru -x '*~' readline-6.3-orig/support/shobj-conf readline-6.3/support/shobj-conf
+--- support/shobj-conf	2014-02-24 03:06:29.000000000 +0100
++++ support/shobj-conf	2014-07-22 11:18:52.000000000 +0200
+@@ -194,9 +194,6 @@
+ 	# Darwin 8 == Mac OS X 10.4; Mac OS X 10.N == Darwin N+4
+ 	*)
+ 		case "${host_os}" in
+-		darwin[89]*|darwin1[012]*)
+-			SHOBJ_ARCHFLAGS='-arch_only `/usr/bin/arch`'
+-			;;
+ 		 *) 	# Mac OS X 10.9 (Mavericks) and later
+ 			SHOBJ_ARCHFLAGS=
+ 			# for 32 and 64bit universal library
diff --git a/pkgs/by-name/re/readline/no-arch_only-8.2.patch b/pkgs/by-name/re/readline/no-arch_only-8.2.patch
new file mode 100644
index 000000000000..06f01ec0891f
--- /dev/null
+++ b/pkgs/by-name/re/readline/no-arch_only-8.2.patch
@@ -0,0 +1,13 @@
+diff -ru -x '*~' readline-6.3-orig/support/shobj-conf readline-6.3/support/shobj-conf
+--- support/shobj-conf	2014-02-24 03:06:29.000000000 +0100
++++ support/shobj-conf	2014-07-22 11:18:52.000000000 +0200
+@@ -159,9 +159,6 @@
+ 	# Darwin 8 == Mac OS X 10.4; Mac OS X 10.N == Darwin N+4
+ 	*)
+ 		case "${host_os}" in
+-		darwin[89]*|darwin1[012]*)
+-			SHOBJ_ARCHFLAGS=
+-			;;
+ 		 *) 	# Mac OS X 10.9 (Mavericks) and later
+ 			SHOBJ_ARCHFLAGS=
+ 			# for 32 and 64bit universal library
diff --git a/pkgs/by-name/re/readline/package.nix b/pkgs/by-name/re/readline/package.nix
new file mode 100644
index 000000000000..8e1e9ee26d07
--- /dev/null
+++ b/pkgs/by-name/re/readline/package.nix
@@ -0,0 +1,129 @@
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  fetchurl,
+  updateAutotoolsGnuConfigScriptsHook,
+  ncurses,
+  termcap,
+  curses-library ? if stdenv.hostPlatform.isWindows then termcap else ncurses,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "readline";
+  version = "8.3p${toString (builtins.length finalAttrs.upstreamPatches)}";
+
+  src = fetchurl {
+    url = "mirror://gnu/readline/readline-${finalAttrs.meta.branch}.tar.gz";
+    hash = "sha256-/lODIERngozUle6NHTwDen66E4nCK8agQfYnl2+QYcw=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+    "doc"
+    "info"
+  ];
+
+  strictDeps = true;
+  propagatedBuildInputs = [ curses-library ];
+  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
+
+  patchFlags = [ "-p0" ];
+
+  upstreamPatches = (
+    let
+      patch =
+        nr: sha256:
+        fetchurl {
+          url = "mirror://gnu/readline/readline-${finalAttrs.meta.branch}-patches/readline83-${nr}";
+          inherit sha256;
+        };
+    in
+    import ./readline-8.3-patches.nix patch
+  );
+
+  patches =
+    lib.optionals (curses-library.pname == "ncurses") [
+      ./link-against-ncurses.patch
+    ]
+    ++ [
+      ./no-arch_only-8.2.patch
+    ]
+    ++ finalAttrs.upstreamPatches
+    ++ lib.optionals stdenv.hostPlatform.isWindows [
+      (fetchpatch {
+        name = "0001-sigwinch.patch";
+        url = "https://github.com/msys2/MINGW-packages/raw/90e7536e3b9c3af55c336d929cfcc32468b2f135/mingw-w64-readline/0001-sigwinch.patch";
+        stripLen = 1;
+        hash = "sha256-sFK6EJrSNl0KLWqFv5zBXaQRuiQoYIZVoZfa8BZqfKA=";
+      })
+      (fetchpatch {
+        name = "0002-event-hook.patch";
+        url = "https://github.com/msys2/MINGW-packages/raw/13d7fe6618496d509bce96e1852e943096cba6fb/mingw-w64-readline/0002-event-hook.patch";
+        stripLen = 1;
+        hash = "sha256-KXI85yKedS/eQ3W0a9rhG9zzN/IQT58qhPdWC2kU0Kw=";
+      })
+      (fetchpatch {
+        name = "0003-no-winsize.patch";
+        url = "https://github.com/msys2/MINGW-packages/raw/13d7fe6618496d509bce96e1852e943096cba6fb/mingw-w64-readline/0003-no-winsize.patch";
+        stripLen = 1;
+        hash = "sha256-+z2ak32RnDIlGbz1RwQAf4r9Scn/C3lNyEpFB5rQ5s8=";
+      })
+      (fetchpatch {
+        name = "0004-locale.patch";
+        url = "https://github.com/msys2/MINGW-packages/raw/f768c4b74708bb397a77e3374cc1e9e6ef647f20/mingw-w64-readline/0004-locale.patch";
+        stripLen = 1;
+        hash = "sha256-dk4343KP4EWXdRRCs8GRQlBgJFgu1rd79RfjwFD/nJc=";
+      })
+    ];
+
+  # Make mingw-w64 provide a dummy alarm() function
+  #
+  # Method borrowed from
+  # https://github.com/msys2/MINGW-packages/commit/35830ab27e5ed35c2a8d486961ab607109f5af50
+  env = lib.optionalAttrs stdenv.hostPlatform.isMinGW {
+    CFLAGS = toString [
+      "-D__USE_MINGW_ALARM"
+      "-D_POSIX"
+    ];
+  };
+
+  # This install error is caused by a very old libtool. We can't autoreconfHook this package,
+  # so this is the best we've got!
+  postInstall = lib.optionalString stdenv.hostPlatform.isOpenBSD ''
+    ln -s $out/lib/libhistory.so* $out/lib/libhistory.so
+    ln -s $out/lib/libreadline.so* $out/lib/libreadline.so
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Library for interactive line editing";
+
+    longDescription = ''
+      The GNU Readline library provides a set of functions for use by
+      applications that allow users to edit command lines as they are
+      typed in.  Both Emacs and vi editing modes are available.  The
+      Readline library includes additional functions to maintain a
+      list of previously-entered command lines, to recall and perhaps
+      reedit those lines, and perform csh-like history expansion on
+      previous commands.
+
+      The history facilities are also placed into a separate library,
+      the History library, as part of the build process.  The History
+      library may be used without Readline in applications which
+      desire its capabilities.
+    '';
+
+    homepage = "https://savannah.gnu.org/projects/readline/";
+
+    license = lib.licenses.gpl3Plus;
+
+    maintainers = [ lib.maintainers.aleksi ];
+
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    branch = "8.3";
+  };
+})
diff --git a/pkgs/by-name/re/readline/readline-7.0-patches.nix b/pkgs/by-name/re/readline/readline-7.0-patches.nix
new file mode 100644
index 000000000000..c4c95d91a0e9
--- /dev/null
+++ b/pkgs/by-name/re/readline/readline-7.0-patches.nix
@@ -0,0 +1,9 @@
+# Automatically generated by `update-patch-set.sh'; do not edit.
+
+patch: [
+  (patch "001" "0xm3sxvwmss7ddyfb11n6pgcqd1aglnpy15g143vzcf75snb7hcs")
+  (patch "002" "0n1dxmqsbjgrfxb1hgk5c6lsraw4ncbnzxlsx7m35nym6lncjiw7")
+  (patch "003" "1027kmymniizcy0zbdlrczxfx3clxcdln5yq05q9yzlc6y9slhwy")
+  (patch "004" "0r3bbaf12iz8m02z6p3fzww2m365fhn71xmzab2p62gj54s6h9gr")
+  (patch "005" "0lxpa4f72y2nsgj6fgrhjk2nmmxvccys6aciwfxwchb5f21rq5fa")
+]
diff --git a/pkgs/by-name/re/readline/readline-8.3-patches.nix b/pkgs/by-name/re/readline/readline-8.3-patches.nix
new file mode 100644
index 000000000000..54d5848238eb
--- /dev/null
+++ b/pkgs/by-name/re/readline/readline-8.3-patches.nix
@@ -0,0 +1,7 @@
+# Automatically generated by `update-patch-set.sh'; do not edit.
+
+patch: [
+  (patch "001" "1pl4midx7kc56bw4ansrdpdjpanv1vmp0p6jghrrgrnv0qqs1w11")
+  (patch "002" "0wklr6h8p2nafk57wzz038j58a1bkrk1mbxsgjzxxxm9dcwn8wz2")
+  (patch "003" "0afvmkj17wm1af0yrcayzzhzhmkwkackjlmidrsgcf6f04vf3pkj")
+]
diff --git a/pkgs/by-name/re/readline/update-patch-set.sh b/pkgs/by-name/re/readline/update-patch-set.sh
new file mode 120000
index 000000000000..d4f5cd2f3126
--- /dev/null
+++ b/pkgs/by-name/re/readline/update-patch-set.sh
@@ -0,0 +1 @@
+../../../shells/bash/update-patch-set.sh
\ No newline at end of file
diff --git a/pkgs/development/libraries/readline/7.0.nix b/pkgs/development/libraries/readline/7.0.nix
deleted file mode 100644
index 28e3ee6234aa..000000000000
--- a/pkgs/development/libraries/readline/7.0.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  ncurses,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "readline";
-  version = "7.0p${toString (builtins.length finalAttrs.upstreamPatches)}";
-
-  src = fetchurl {
-    url = "mirror://gnu/readline/readline-${finalAttrs.meta.branch}.tar.gz";
-    hash = "sha256-dQ1DcYUob0CjaeHk9HZO2pMrlFm17JpzFig5PdPTIzQ=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-    "doc"
-    "info"
-  ];
-
-  strictDeps = true;
-  propagatedBuildInputs = [ ncurses ];
-
-  patchFlags = [ "-p0" ];
-
-  upstreamPatches = (
-    let
-      patch =
-        nr: sha256:
-        fetchurl {
-          url = "mirror://gnu/readline/readline-${finalAttrs.meta.branch}-patches/readline70-${nr}";
-          inherit sha256;
-        };
-    in
-    import ./readline-7.0-patches.nix patch
-  );
-
-  patches = [
-    ./link-against-ncurses.patch
-    ./no-arch_only-6.3.patch
-  ]
-  ++ finalAttrs.upstreamPatches;
-
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = "-std=gnu17";
-  };
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "Library for interactive line editing";
-
-    longDescription = ''
-      The GNU Readline library provides a set of functions for use by
-      applications that allow users to edit command lines as they are
-      typed in.  Both Emacs and vi editing modes are available.  The
-      Readline library includes additional functions to maintain a
-      list of previously-entered command lines, to recall and perhaps
-      reedit those lines, and perform csh-like history expansion on
-      previous commands.
-
-      The history facilities are also placed into a separate library,
-      the History library, as part of the build process.  The History
-      library may be used without Readline in applications which
-      desire its capabilities.
-    '';
-
-    homepage = "https://savannah.gnu.org/projects/readline/";
-
-    license = lib.licenses.gpl3Plus;
-
-    maintainers = [ lib.maintainers.aleksi ];
-
-    platforms = lib.platforms.unix;
-    branch = "7.0";
-  };
-})
diff --git a/pkgs/development/libraries/readline/8.3.nix b/pkgs/development/libraries/readline/8.3.nix
deleted file mode 100644
index 8e1e9ee26d07..000000000000
--- a/pkgs/development/libraries/readline/8.3.nix
+++ /dev/null
@@ -1,129 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchpatch,
-  fetchurl,
-  updateAutotoolsGnuConfigScriptsHook,
-  ncurses,
-  termcap,
-  curses-library ? if stdenv.hostPlatform.isWindows then termcap else ncurses,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "readline";
-  version = "8.3p${toString (builtins.length finalAttrs.upstreamPatches)}";
-
-  src = fetchurl {
-    url = "mirror://gnu/readline/readline-${finalAttrs.meta.branch}.tar.gz";
-    hash = "sha256-/lODIERngozUle6NHTwDen66E4nCK8agQfYnl2+QYcw=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-    "doc"
-    "info"
-  ];
-
-  strictDeps = true;
-  propagatedBuildInputs = [ curses-library ];
-  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
-
-  patchFlags = [ "-p0" ];
-
-  upstreamPatches = (
-    let
-      patch =
-        nr: sha256:
-        fetchurl {
-          url = "mirror://gnu/readline/readline-${finalAttrs.meta.branch}-patches/readline83-${nr}";
-          inherit sha256;
-        };
-    in
-    import ./readline-8.3-patches.nix patch
-  );
-
-  patches =
-    lib.optionals (curses-library.pname == "ncurses") [
-      ./link-against-ncurses.patch
-    ]
-    ++ [
-      ./no-arch_only-8.2.patch
-    ]
-    ++ finalAttrs.upstreamPatches
-    ++ lib.optionals stdenv.hostPlatform.isWindows [
-      (fetchpatch {
-        name = "0001-sigwinch.patch";
-        url = "https://github.com/msys2/MINGW-packages/raw/90e7536e3b9c3af55c336d929cfcc32468b2f135/mingw-w64-readline/0001-sigwinch.patch";
-        stripLen = 1;
-        hash = "sha256-sFK6EJrSNl0KLWqFv5zBXaQRuiQoYIZVoZfa8BZqfKA=";
-      })
-      (fetchpatch {
-        name = "0002-event-hook.patch";
-        url = "https://github.com/msys2/MINGW-packages/raw/13d7fe6618496d509bce96e1852e943096cba6fb/mingw-w64-readline/0002-event-hook.patch";
-        stripLen = 1;
-        hash = "sha256-KXI85yKedS/eQ3W0a9rhG9zzN/IQT58qhPdWC2kU0Kw=";
-      })
-      (fetchpatch {
-        name = "0003-no-winsize.patch";
-        url = "https://github.com/msys2/MINGW-packages/raw/13d7fe6618496d509bce96e1852e943096cba6fb/mingw-w64-readline/0003-no-winsize.patch";
-        stripLen = 1;
-        hash = "sha256-+z2ak32RnDIlGbz1RwQAf4r9Scn/C3lNyEpFB5rQ5s8=";
-      })
-      (fetchpatch {
-        name = "0004-locale.patch";
-        url = "https://github.com/msys2/MINGW-packages/raw/f768c4b74708bb397a77e3374cc1e9e6ef647f20/mingw-w64-readline/0004-locale.patch";
-        stripLen = 1;
-        hash = "sha256-dk4343KP4EWXdRRCs8GRQlBgJFgu1rd79RfjwFD/nJc=";
-      })
-    ];
-
-  # Make mingw-w64 provide a dummy alarm() function
-  #
-  # Method borrowed from
-  # https://github.com/msys2/MINGW-packages/commit/35830ab27e5ed35c2a8d486961ab607109f5af50
-  env = lib.optionalAttrs stdenv.hostPlatform.isMinGW {
-    CFLAGS = toString [
-      "-D__USE_MINGW_ALARM"
-      "-D_POSIX"
-    ];
-  };
-
-  # This install error is caused by a very old libtool. We can't autoreconfHook this package,
-  # so this is the best we've got!
-  postInstall = lib.optionalString stdenv.hostPlatform.isOpenBSD ''
-    ln -s $out/lib/libhistory.so* $out/lib/libhistory.so
-    ln -s $out/lib/libreadline.so* $out/lib/libreadline.so
-  '';
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "Library for interactive line editing";
-
-    longDescription = ''
-      The GNU Readline library provides a set of functions for use by
-      applications that allow users to edit command lines as they are
-      typed in.  Both Emacs and vi editing modes are available.  The
-      Readline library includes additional functions to maintain a
-      list of previously-entered command lines, to recall and perhaps
-      reedit those lines, and perform csh-like history expansion on
-      previous commands.
-
-      The history facilities are also placed into a separate library,
-      the History library, as part of the build process.  The History
-      library may be used without Readline in applications which
-      desire its capabilities.
-    '';
-
-    homepage = "https://savannah.gnu.org/projects/readline/";
-
-    license = lib.licenses.gpl3Plus;
-
-    maintainers = [ lib.maintainers.aleksi ];
-
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-    branch = "8.3";
-  };
-})
diff --git a/pkgs/development/libraries/readline/link-against-ncurses.patch b/pkgs/development/libraries/readline/link-against-ncurses.patch
deleted file mode 100644
index 0fd0598f4650..000000000000
--- a/pkgs/development/libraries/readline/link-against-ncurses.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-This patch is to make sure that `libncurses' is among the `NEEDED'
-dependencies of `libreadline.so' and `libhistory.so'.
-
-Failing to do that, applications linking against Readline are
-forced to explicitly link against libncurses as well; in addition,
-this trick doesn't work when using GNU ld's `--as-needed'.
-
---- shlib/Makefile.in	2009-01-06 18:03:22.000000000 +0100
-+++ shlib/Makefile.in	2009-07-27 14:43:25.000000000 +0200
-@@ -84,7 +84,7 @@ SHOBJ_LDFLAGS = @SHOBJ_LDFLAGS@
- SHOBJ_XLDFLAGS = @SHOBJ_XLDFLAGS@
- SHOBJ_LIBS = @SHOBJ_LIBS@
- 
--SHLIB_XLDFLAGS = @LDFLAGS@ @SHLIB_XLDFLAGS@
-+SHLIB_XLDFLAGS = @LDFLAGS@ @SHLIB_XLDFLAGS@ -lncurses
- SHLIB_LIBS = @SHLIB_LIBS@
- 
- SHLIB_DOT = @SHLIB_DOT@
diff --git a/pkgs/development/libraries/readline/no-arch_only-6.3.patch b/pkgs/development/libraries/readline/no-arch_only-6.3.patch
deleted file mode 100644
index 7c46dbad962a..000000000000
--- a/pkgs/development/libraries/readline/no-arch_only-6.3.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff -ru -x '*~' readline-6.3-orig/support/shobj-conf readline-6.3/support/shobj-conf
---- support/shobj-conf	2014-02-24 03:06:29.000000000 +0100
-+++ support/shobj-conf	2014-07-22 11:18:52.000000000 +0200
-@@ -194,9 +194,6 @@
- 	# Darwin 8 == Mac OS X 10.4; Mac OS X 10.N == Darwin N+4
- 	*)
- 		case "${host_os}" in
--		darwin[89]*|darwin1[012]*)
--			SHOBJ_ARCHFLAGS='-arch_only `/usr/bin/arch`'
--			;;
- 		 *) 	# Mac OS X 10.9 (Mavericks) and later
- 			SHOBJ_ARCHFLAGS=
- 			# for 32 and 64bit universal library
diff --git a/pkgs/development/libraries/readline/no-arch_only-8.2.patch b/pkgs/development/libraries/readline/no-arch_only-8.2.patch
deleted file mode 100644
index 06f01ec0891f..000000000000
--- a/pkgs/development/libraries/readline/no-arch_only-8.2.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff -ru -x '*~' readline-6.3-orig/support/shobj-conf readline-6.3/support/shobj-conf
---- support/shobj-conf	2014-02-24 03:06:29.000000000 +0100
-+++ support/shobj-conf	2014-07-22 11:18:52.000000000 +0200
-@@ -159,9 +159,6 @@
- 	# Darwin 8 == Mac OS X 10.4; Mac OS X 10.N == Darwin N+4
- 	*)
- 		case "${host_os}" in
--		darwin[89]*|darwin1[012]*)
--			SHOBJ_ARCHFLAGS=
--			;;
- 		 *) 	# Mac OS X 10.9 (Mavericks) and later
- 			SHOBJ_ARCHFLAGS=
- 			# for 32 and 64bit universal library
diff --git a/pkgs/development/libraries/readline/readline-7.0-patches.nix b/pkgs/development/libraries/readline/readline-7.0-patches.nix
deleted file mode 100644
index c4c95d91a0e9..000000000000
--- a/pkgs/development/libraries/readline/readline-7.0-patches.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-# Automatically generated by `update-patch-set.sh'; do not edit.
-
-patch: [
-  (patch "001" "0xm3sxvwmss7ddyfb11n6pgcqd1aglnpy15g143vzcf75snb7hcs")
-  (patch "002" "0n1dxmqsbjgrfxb1hgk5c6lsraw4ncbnzxlsx7m35nym6lncjiw7")
-  (patch "003" "1027kmymniizcy0zbdlrczxfx3clxcdln5yq05q9yzlc6y9slhwy")
-  (patch "004" "0r3bbaf12iz8m02z6p3fzww2m365fhn71xmzab2p62gj54s6h9gr")
-  (patch "005" "0lxpa4f72y2nsgj6fgrhjk2nmmxvccys6aciwfxwchb5f21rq5fa")
-]
diff --git a/pkgs/development/libraries/readline/readline-8.3-patches.nix b/pkgs/development/libraries/readline/readline-8.3-patches.nix
deleted file mode 100644
index 54d5848238eb..000000000000
--- a/pkgs/development/libraries/readline/readline-8.3-patches.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-# Automatically generated by `update-patch-set.sh'; do not edit.
-
-patch: [
-  (patch "001" "1pl4midx7kc56bw4ansrdpdjpanv1vmp0p6jghrrgrnv0qqs1w11")
-  (patch "002" "0wklr6h8p2nafk57wzz038j58a1bkrk1mbxsgjzxxxm9dcwn8wz2")
-  (patch "003" "0afvmkj17wm1af0yrcayzzhzhmkwkackjlmidrsgcf6f04vf3pkj")
-]
diff --git a/pkgs/development/libraries/readline/update-patch-set.sh b/pkgs/development/libraries/readline/update-patch-set.sh
deleted file mode 120000
index d4f5cd2f3126..000000000000
--- a/pkgs/development/libraries/readline/update-patch-set.sh
+++ /dev/null
@@ -1 +0,0 @@
-../../../shells/bash/update-patch-set.sh
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98b7cc9dcdcc..248cb0ea7cf6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5964,9 +5964,7 @@ with pkgs;
     }
   );
 
-  readline70 = callPackage ../development/libraries/readline/7.0.nix { };
-
-  readline = callPackage ../development/libraries/readline/8.3.nix { };
+  readline70 = callPackage ../by-name/re/readline/7.0.nix { };
 
   readmdict = with python3Packages; toPythonApplication readmdict;
 
