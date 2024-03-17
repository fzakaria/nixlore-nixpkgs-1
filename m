From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/72] expect: clean up the patches a bit
Date: Sun, 17 Mar 2024 07:48:51 +0000
Message-ID: <296581.patch.748300bc7938@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/748300bc79384b52695b7403549ac2cbba742583
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/expect/default.nix            | 16 +++++----
 .../misc/expect/fix-darwin-bsd-clang16.patch  | 33 +++++++++++++++++++
 .../misc/expect/fix-darwin-clang16.patch      | 33 -------------------
 3 files changed, 42 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/tools/misc/expect/fix-darwin-bsd-clang16.patch
 delete mode 100644 pkgs/tools/misc/expect/fix-darwin-clang16.patch

diff --git a/pkgs/tools/misc/expect/default.nix b/pkgs/tools/misc/expect/default.nix
index 9bdc88c124d5..4fafe4787754 100644
--- a/pkgs/tools/misc/expect/default.nix
+++ b/pkgs/tools/misc/expect/default.nix
@@ -9,12 +9,7 @@ tcl.mkTclDerivation rec {
     hash = "sha256-Safag7C92fRtBKBN7sGcd2e7mjI+QMR4H4nK92C5LDQ=";
   };
 
-  patches = lib.optionals (!stdenv.isFreeBSD) [
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/buildroot/buildroot/c05e6aa361a4049eabd8b21eb64a34899ef83fc7/package/expect/0001-enable-cross-compilation.patch";
-      hash = "sha256-yyzE0Jjac5qaj7Svn4VpMiAqSNLYrw7VZbtFqgMVncs=";
-    })
-  ] ++ [
+  patches = [
     (substituteAll {
       src = ./fix-cross-compilation.patch;
       tcl = "${buildPackages.tcl}/bin/tclsh";
@@ -29,8 +24,15 @@ tcl.mkTclDerivation rec {
       hash = "sha256-PxQQ9roWgVXUoCMxkXEgu+it26ES/JuzHF6oML/nk54=";
     })
     # Include `sys/ioctl.h` and `util.h` on Darwin, which are required for `ioctl` and `openpty`.
-    ./fix-darwin-clang16.patch
+    # Include `termios.h` on FreeBSD for `openpty`
+    ./fix-darwin-bsd-clang16.patch
+  ] ++ lib.optionals (!stdenv.isFreeBSD) [
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/buildroot/buildroot/c05e6aa361a4049eabd8b21eb64a34899ef83fc7/package/expect/0001-enable-cross-compilation.patch";
+      hash = "sha256-yyzE0Jjac5qaj7Svn4VpMiAqSNLYrw7VZbtFqgMVncs=";
+    })
   ] ++ lib.optionals (stdenv.isFreeBSD) [
+    # a nightmare, truly. context: https://github.com/NixOS/nixpkgs/pull/311770#issuecomment-2113440745
     ./link-unversioned.patch
   ];
 
diff --git a/pkgs/tools/misc/expect/fix-darwin-bsd-clang16.patch b/pkgs/tools/misc/expect/fix-darwin-bsd-clang16.patch
new file mode 100644
index 000000000000..928c8110c9ab
--- /dev/null
+++ b/pkgs/tools/misc/expect/fix-darwin-bsd-clang16.patch
@@ -0,0 +1,33 @@
+diff -ur a/exp_win.c b/exp_win.c
+--- a/exp_win.c	2018-02-02 14:15:52.000000000 -0500
++++ b/exp_win.c	2023-10-10 07:47:33.082690432 -0400
+@@ -39,7 +39,8 @@
+ /* Sigh.  On AIX 2.3, termios.h exists but does not define TIOCGWINSZ */
+ /* Instead, it has to come from ioctl.h.  However, As I said above, this */
+ /* can't be cavalierly included on all machines, even when it exists. */
+-#if defined(HAVE_TERMIOS) && !defined(HAVE_TIOCGWINSZ_IN_TERMIOS_H)
++/* Darwin also has termios.h, but it requires ioctl.h for `ioctl`. */
++#if defined(HAVE_TERMIOS) && (defined(__APPLE__) || !defined(HAVE_TIOCGWINSZ_IN_TERMIOS_H))
+ #  include <sys/ioctl.h>
+ #endif
+ 
+diff -ur d/pty_termios.c c/pty_termios.c
+--- d/pty_termios.c	2023-10-10 07:59:23.244452442 -0400
++++ c/pty_termios.c	2023-10-10 08:00:35.303231582 -0400
+@@ -7,7 +7,15 @@
+ 
+ */
+ 
+-#include <pty.h> /* openpty */
++/* openpty */
++#if defined(__APPLE__)
++#include <util.h>
++#elif defined(__FreeBSD__)
++#include <termios.h>
++#else /* pty.h is Linux-specific */
++#include <pty.h>
++#endif
++
+ #include <stdio.h>
+ #include <signal.h>
+ 
diff --git a/pkgs/tools/misc/expect/fix-darwin-clang16.patch b/pkgs/tools/misc/expect/fix-darwin-clang16.patch
deleted file mode 100644
index 928c8110c9ab..000000000000
--- a/pkgs/tools/misc/expect/fix-darwin-clang16.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-diff -ur a/exp_win.c b/exp_win.c
---- a/exp_win.c	2018-02-02 14:15:52.000000000 -0500
-+++ b/exp_win.c	2023-10-10 07:47:33.082690432 -0400
-@@ -39,7 +39,8 @@
- /* Sigh.  On AIX 2.3, termios.h exists but does not define TIOCGWINSZ */
- /* Instead, it has to come from ioctl.h.  However, As I said above, this */
- /* can't be cavalierly included on all machines, even when it exists. */
--#if defined(HAVE_TERMIOS) && !defined(HAVE_TIOCGWINSZ_IN_TERMIOS_H)
-+/* Darwin also has termios.h, but it requires ioctl.h for `ioctl`. */
-+#if defined(HAVE_TERMIOS) && (defined(__APPLE__) || !defined(HAVE_TIOCGWINSZ_IN_TERMIOS_H))
- #  include <sys/ioctl.h>
- #endif
- 
-diff -ur d/pty_termios.c c/pty_termios.c
---- d/pty_termios.c	2023-10-10 07:59:23.244452442 -0400
-+++ c/pty_termios.c	2023-10-10 08:00:35.303231582 -0400
-@@ -7,7 +7,15 @@
- 
- */
- 
--#include <pty.h> /* openpty */
-+/* openpty */
-+#if defined(__APPLE__)
-+#include <util.h>
-+#elif defined(__FreeBSD__)
-+#include <termios.h>
-+#else /* pty.h is Linux-specific */
-+#include <pty.h>
-+#endif
-+
- #include <stdio.h>
- #include <signal.h>
- 
