From: "Tomo" <68489118+tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mpack: move to pkgs/by-name/mp
Date: Mon, 20 May 2024 23:33:47 +0000
Message-ID: <313259.patch.0b43348b0679@nixpkgs.nixlore.dev>
In-Reply-To: <313259@nixpkgs.nixlore.dev>
References: <313259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313259/commits/0b43348b0679f6bf92054e4b56e23e6feef5e45a
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpack/CVE-2011-4919.patch     | 23 ++++++++++++
 pkgs/by-name/mp/mpack/build-fix.patch         | 29 +++++++++++++++
 pkgs/by-name/mp/mpack/package.nix             | 36 +++++++++++++++++++
 .../by-name/mp/mpack/sendmail-via-execvp.diff | 12 +++++++
 .../networking/mpack/CVE-2011-4919.patch      | 23 ------------
 pkgs/tools/networking/mpack/build-fix.patch   | 29 ---------------
 pkgs/tools/networking/mpack/default.nix       | 36 -------------------
 .../networking/mpack/sendmail-via-execvp.diff | 12 -------
 pkgs/top-level/all-packages.nix               |  2 --
 9 files changed, 100 insertions(+), 102 deletions(-)
 create mode 100644 pkgs/by-name/mp/mpack/CVE-2011-4919.patch
 create mode 100644 pkgs/by-name/mp/mpack/build-fix.patch
 create mode 100644 pkgs/by-name/mp/mpack/package.nix
 create mode 100644 pkgs/by-name/mp/mpack/sendmail-via-execvp.diff
 delete mode 100644 pkgs/tools/networking/mpack/CVE-2011-4919.patch
 delete mode 100644 pkgs/tools/networking/mpack/build-fix.patch
 delete mode 100644 pkgs/tools/networking/mpack/default.nix
 delete mode 100644 pkgs/tools/networking/mpack/sendmail-via-execvp.diff

diff --git a/pkgs/by-name/mp/mpack/CVE-2011-4919.patch b/pkgs/by-name/mp/mpack/CVE-2011-4919.patch
new file mode 100644
index 000000000000..10b9a1116ef3
--- /dev/null
+++ b/pkgs/by-name/mp/mpack/CVE-2011-4919.patch
@@ -0,0 +1,23 @@
+commit 0c87201f64491575350b18d04c62ec142e119d1f
+Author: Sebastian Pipping <sebastian@pipping.org>
+Date:   Sat, 31 Dec 2011 19:17:20 +0000 (20:17 +0100)
+Source: https://web.archive.org/web/20120128080247/http://git.goodpoint.de/?p=mpack.git;a=commitdiff;h=0c87201f64491575350b18d04c62ec142e119d1f
+
+    Fix permissions
+
+diff --git a/unixos.c b/unixos.c
+index fa6d0a7..0e2f469 100644 (file)
+--- a/unixos.c
++++ b/unixos.c
+@@ -134,9 +134,9 @@ FILE *os_createnewfile(char *fname)
+     FILE *ret;
+      
+ #ifdef O_EXCL
+-    fd=open(fname, O_RDWR|O_CREAT|O_EXCL, 0644);
++    fd=open(fname, O_RDWR|O_CREAT|O_EXCL, 0600);
+ #else
+-    fd=open(fname, O_RDWR|O_CREAT|O_TRUNC, 0644);
++    fd=open(fname, O_RDWR|O_CREAT|O_TRUNC, 0600);
+ #endif
+ 
+     if (fd == -1)
diff --git a/pkgs/by-name/mp/mpack/build-fix.patch b/pkgs/by-name/mp/mpack/build-fix.patch
new file mode 100644
index 000000000000..0329bedd07f3
--- /dev/null
+++ b/pkgs/by-name/mp/mpack/build-fix.patch
@@ -0,0 +1,29 @@
+diff -ubr mpack-1.6-orig/unixos.c mpack-1.6/unixos.c
+--- mpack-1.6-orig/unixos.c	2013-08-17 14:32:38.102772775 +0200
++++ mpack-1.6/unixos.c	2013-08-17 14:32:43.180792505 +0200
+@@ -38,10 +38,6 @@
+ #define MAXHOSTNAMELEN 64
+ #endif
+ 
+-extern int errno;
+-extern char *malloc();
+-extern char *getenv();
+-
+ int overwrite_files = 0;
+ int didchat;
+ 
+Only in mpack-1.6: unixos.o
+Only in mpack-1.6: unixunpk.o
+Only in mpack-1.6: uudecode.o
+diff -ubr mpack-1.6-orig/xmalloc.c mpack-1.6/xmalloc.c
+--- mpack-1.6-orig/xmalloc.c	2013-08-17 14:32:38.102772775 +0200
++++ mpack-1.6/xmalloc.c	2013-08-17 14:33:08.900892319 +0200
+@@ -24,7 +24,6 @@
+  */
+ #include <stdio.h>
+ #include <string.h>
+-extern char *malloc(), *realloc();
+ 
+ char *xmalloc (int size)
+ {
+Only in mpack-1.6: xmalloc.o
diff --git a/pkgs/by-name/mp/mpack/package.nix b/pkgs/by-name/mp/mpack/package.nix
new file mode 100644
index 000000000000..669ef500c455
--- /dev/null
+++ b/pkgs/by-name/mp/mpack/package.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "mpack";
+  version = "1.6";
+
+  src = fetchurl {
+    url = "http://ftp.andrew.cmu.edu/pub/mpack/mpack-${version}.tar.gz";
+    sha256 = "0k590z96509k96zxmhv72gkwhrlf55jkmyqlzi72m61r7axhhh97";
+  };
+
+  patches = [ ./build-fix.patch ./sendmail-via-execvp.diff ./CVE-2011-4919.patch ];
+
+  postPatch = ''
+    for f in *.{c,man,pl,unix} ; do
+      substituteInPlace $f --replace /usr/tmp /tmp
+    done
+
+    # this just shuts up some warnings
+    for f in {decode,encode,part,unixos,unixpk,unixunpk,xmalloc}.c ; do
+      sed -i 'i#include <stdlib.h>' $f
+    done
+  '';
+
+  postInstall = ''
+    install -Dm644 -t $out/share/doc/mpack INSTALL README.*
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Utilities for encoding and decoding binary files in MIME";
+    license = licenses.free;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/mp/mpack/sendmail-via-execvp.diff b/pkgs/by-name/mp/mpack/sendmail-via-execvp.diff
new file mode 100644
index 000000000000..8f10901038d6
--- /dev/null
+++ b/pkgs/by-name/mp/mpack/sendmail-via-execvp.diff
@@ -0,0 +1,12 @@
+--- mpack-1.6/unixpk.c	2003-07-21 22:50:41.000000000 +0200
++++ mpack-1.6/unixpk.c	2018-09-16 12:57:14.104026964 +0200
+@@ -254,8 +254,9 @@
+ #ifdef SCO
+     execv("/usr/lib/mail/execmail", addr+start);
+ #else
++    execvp("sendmail", addr+start);
+     execv("/usr/lib/sendmail", addr+start);
+     execv("/usr/sbin/sendmail", addr+start);
+ #endif
+     perror("execv");
+     _exit(1);
diff --git a/pkgs/tools/networking/mpack/CVE-2011-4919.patch b/pkgs/tools/networking/mpack/CVE-2011-4919.patch
deleted file mode 100644
index 10b9a1116ef3..000000000000
--- a/pkgs/tools/networking/mpack/CVE-2011-4919.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-commit 0c87201f64491575350b18d04c62ec142e119d1f
-Author: Sebastian Pipping <sebastian@pipping.org>
-Date:   Sat, 31 Dec 2011 19:17:20 +0000 (20:17 +0100)
-Source: https://web.archive.org/web/20120128080247/http://git.goodpoint.de/?p=mpack.git;a=commitdiff;h=0c87201f64491575350b18d04c62ec142e119d1f
-
-    Fix permissions
-
-diff --git a/unixos.c b/unixos.c
-index fa6d0a7..0e2f469 100644 (file)
---- a/unixos.c
-+++ b/unixos.c
-@@ -134,9 +134,9 @@ FILE *os_createnewfile(char *fname)
-     FILE *ret;
-      
- #ifdef O_EXCL
--    fd=open(fname, O_RDWR|O_CREAT|O_EXCL, 0644);
-+    fd=open(fname, O_RDWR|O_CREAT|O_EXCL, 0600);
- #else
--    fd=open(fname, O_RDWR|O_CREAT|O_TRUNC, 0644);
-+    fd=open(fname, O_RDWR|O_CREAT|O_TRUNC, 0600);
- #endif
- 
-     if (fd == -1)
diff --git a/pkgs/tools/networking/mpack/build-fix.patch b/pkgs/tools/networking/mpack/build-fix.patch
deleted file mode 100644
index 0329bedd07f3..000000000000
--- a/pkgs/tools/networking/mpack/build-fix.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff -ubr mpack-1.6-orig/unixos.c mpack-1.6/unixos.c
---- mpack-1.6-orig/unixos.c	2013-08-17 14:32:38.102772775 +0200
-+++ mpack-1.6/unixos.c	2013-08-17 14:32:43.180792505 +0200
-@@ -38,10 +38,6 @@
- #define MAXHOSTNAMELEN 64
- #endif
- 
--extern int errno;
--extern char *malloc();
--extern char *getenv();
--
- int overwrite_files = 0;
- int didchat;
- 
-Only in mpack-1.6: unixos.o
-Only in mpack-1.6: unixunpk.o
-Only in mpack-1.6: uudecode.o
-diff -ubr mpack-1.6-orig/xmalloc.c mpack-1.6/xmalloc.c
---- mpack-1.6-orig/xmalloc.c	2013-08-17 14:32:38.102772775 +0200
-+++ mpack-1.6/xmalloc.c	2013-08-17 14:33:08.900892319 +0200
-@@ -24,7 +24,6 @@
-  */
- #include <stdio.h>
- #include <string.h>
--extern char *malloc(), *realloc();
- 
- char *xmalloc (int size)
- {
-Only in mpack-1.6: xmalloc.o
diff --git a/pkgs/tools/networking/mpack/default.nix b/pkgs/tools/networking/mpack/default.nix
deleted file mode 100644
index 669ef500c455..000000000000
--- a/pkgs/tools/networking/mpack/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  pname = "mpack";
-  version = "1.6";
-
-  src = fetchurl {
-    url = "http://ftp.andrew.cmu.edu/pub/mpack/mpack-${version}.tar.gz";
-    sha256 = "0k590z96509k96zxmhv72gkwhrlf55jkmyqlzi72m61r7axhhh97";
-  };
-
-  patches = [ ./build-fix.patch ./sendmail-via-execvp.diff ./CVE-2011-4919.patch ];
-
-  postPatch = ''
-    for f in *.{c,man,pl,unix} ; do
-      substituteInPlace $f --replace /usr/tmp /tmp
-    done
-
-    # this just shuts up some warnings
-    for f in {decode,encode,part,unixos,unixpk,unixunpk,xmalloc}.c ; do
-      sed -i 'i#include <stdlib.h>' $f
-    done
-  '';
-
-  postInstall = ''
-    install -Dm644 -t $out/share/doc/mpack INSTALL README.*
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Utilities for encoding and decoding binary files in MIME";
-    license = licenses.free;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/tools/networking/mpack/sendmail-via-execvp.diff b/pkgs/tools/networking/mpack/sendmail-via-execvp.diff
deleted file mode 100644
index 8f10901038d6..000000000000
--- a/pkgs/tools/networking/mpack/sendmail-via-execvp.diff
+++ /dev/null
@@ -1,12 +0,0 @@
---- mpack-1.6/unixpk.c	2003-07-21 22:50:41.000000000 +0200
-+++ mpack-1.6/unixpk.c	2018-09-16 12:57:14.104026964 +0200
-@@ -254,8 +254,9 @@
- #ifdef SCO
-     execv("/usr/lib/mail/execmail", addr+start);
- #else
-+    execvp("sendmail", addr+start);
-     execv("/usr/lib/sendmail", addr+start);
-     execv("/usr/sbin/sendmail", addr+start);
- #endif
-     perror("execv");
-     _exit(1);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce162c99e57e..6a5a2b12f8fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11011,8 +11011,6 @@ with pkgs;
 
   mkgmap-splitter = callPackage ../applications/misc/mkgmap/splitter { };
 
-  mpack = callPackage ../tools/networking/mpack { };
-
   mtm = callPackage ../tools/misc/mtm { };
 
   op-geth = callPackage ../applications/blockchains/optimism/geth.nix {
