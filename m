From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unixcw: build cwcp
Date: Fri, 14 Feb 2025 04:16:40 +0000
Message-ID: <381948.patch.6288f880889a@nixpkgs.nixlore.dev>
In-Reply-To: <381948@nixpkgs.nixlore.dev>
References: <381948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381948/commits/6288f880889a22e30696302d55b8e1e0ec4f68f7
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unixcw/package.nix            | 13 ++++++++++++
 pkgs/by-name/un/unixcw/unixcw-3.6-tinfo.patch | 20 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/un/unixcw/unixcw-3.6-tinfo.patch

diff --git a/pkgs/by-name/un/unixcw/package.nix b/pkgs/by-name/un/unixcw/package.nix
index df8e8fe0469f..fc169b90d32f 100644
--- a/pkgs/by-name/un/unixcw/package.nix
+++ b/pkgs/by-name/un/unixcw/package.nix
@@ -6,6 +6,8 @@
   alsa-lib,
   pkg-config,
   qt5,
+  ncurses,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,9 +21,19 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./remove-use-of-dlopen.patch
+
+    # fix pkg-config searching for ncurses
+    # yoinked from gentoo (https://gitweb.gentoo.org/repo/gentoo.git/tree/media-radio/unixcw/files/unixcw-3.6-tinfo.patch), with modifications
+    ./unixcw-3.6-tinfo.patch
   ];
 
+  postPatch = ''
+    substituteInPlace src/cwcp/Makefile.am \
+      --replace-fail '-lcurses' '-lncurses'
+  '';
+
   nativeBuildInputs = [
+    autoreconfHook
     pkg-config
     qt5.wrapQtAppsHook
   ];
@@ -30,6 +42,7 @@ stdenv.mkDerivation rec {
     libpulseaudio
     alsa-lib
     qt5.qtbase
+    ncurses
   ];
 
   CFLAGS = "-lasound -lpulse-simple";
diff --git a/pkgs/by-name/un/unixcw/unixcw-3.6-tinfo.patch b/pkgs/by-name/un/unixcw/unixcw-3.6-tinfo.patch
new file mode 100644
index 000000000000..01038fa1fdd8
--- /dev/null
+++ b/pkgs/by-name/un/unixcw/unixcw-3.6-tinfo.patch
@@ -0,0 +1,20 @@
+--- a/configure.ac	2017-03-07 13:31:46.074580930 +0100
++++ b/configure.ac	2017-03-07 13:33:25.640924331 +0100
+@@ -347,7 +347,7 @@
+     AC_DEFINE([LIBCW_WITH_PULSEAUDIO], [1], [Define as 1 if your build machine can support PulseAudio.])
+ fi
+ 
+-
++PKG_PROG_PKG_CONFIG
+ 
+ if test "$enable_cwcp" = "no" ; then
+    WITH_CWCP='no'
+@@ -355,6 +355,7 @@
+     AC_CHECK_LIB(curses, initscr)
+-    if test $ac_cv_lib_curses_initscr = 'yes' ; then
++    if true ; then
+ 	WITH_CWCP='yes'
++	PKG_CHECK_MODULES(ncurses, ncurses, [NCURSES_LIB="$ncurses_LIBS"], )
+     else
+ 	WITH_CWCP='no'
+ 	AC_MSG_WARN([Cannot find libcurses - unable to build cwcp])
