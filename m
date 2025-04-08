From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unclutter: unbreak on gcc 14, modernize
Date: Tue, 08 Apr 2025 02:00:03 +0000
Message-ID: <396975.patch.e1f02eadb6ab@nixpkgs.nixlore.dev>
In-Reply-To: <396975@nixpkgs.nixlore.dev>
References: <396975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396975/commits/e1f02eadb6abf8300c973f3414daff935ead97b8
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unclutter/gcc14-fix.patch | 78 +++++++++++++++++++++++
 pkgs/by-name/un/unclutter/package.nix     | 14 ++--
 2 files changed, 86 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/un/unclutter/gcc14-fix.patch

diff --git a/pkgs/by-name/un/unclutter/gcc14-fix.patch b/pkgs/by-name/un/unclutter/gcc14-fix.patch
new file mode 100644
index 000000000000..bb266d67d3fd
--- /dev/null
+++ b/pkgs/by-name/un/unclutter/gcc14-fix.patch
@@ -0,0 +1,78 @@
+diff --git a/unclutter.c b/unclutter.c
+index 23bb99b..c71625b 100755
+--- a/unclutter.c
++++ b/unclutter.c
+@@ -24,14 +24,15 @@
+ #include <X11/Xutil.h>
+ #include <X11/Xproto.h>
+ #include <stdio.h>
++#include <stdlib.h>
+ #include "vroot.h"
+ 
+ char *progname;
+-pexit(str)char *str;{
++void pexit(char *str){
+     fprintf(stderr,"%s: %s\n",progname,str);
+     exit(1);
+ }
+-usage(){
++void usage(){
+     pexit("usage:\n\
+ 	-display <display>\n\
+ 	-idle <seconds>		time between polls to detect idleness.\n\
+@@ -58,9 +59,7 @@ usage(){
+  * ignore these errors.
+  */
+ int (*defaulthandler)();
+-int errorhandler(display,error)
+-Display *display;
+-XErrorEvent *error;
++int errorhandler(Display *display, XErrorEvent *error)
+ {
+     if(error->error_code!=BadWindow)
+ 	(*defaulthandler)(display,error);
+@@ -72,9 +71,7 @@ char **names;	/* -> argv list of names to avoid */
+  * return true if window has a wm_name and the start of it matches
+  * one of the given names to avoid
+  */
+-nameinlist(display,window)
+-Display *display;
+-Window window;
++int nameinlist(Display *display, Window window)
+ {
+     char **cpp;
+     char *name;
+@@ -93,9 +90,7 @@ Window window;
+ /*
+  * create a small 1x1 curssor with all pixels masked out on the given screen.
+  */
+-createnullcursor(display,root)
+-Display *display;
+-Window root;
++Cursor createnullcursor(Display *display, Window root)
+ {
+     Pixmap cursormask;
+     XGCValues xgc;
+@@ -117,7 +112,7 @@ Window root;
+     return cursor;
+ }
+ 
+-main(argc,argv)char **argv;{
++int main(int argc,char **argv) {
+     Display *display;
+     int screen,oldx = -99,oldy = -99,numscreens;
+     int doroot = 0, jitter = 0, idletime = 5, usegrabmethod = 0, waitagain = 0,
+diff --git a/vroot.h b/vroot.h
+index 0f32668..edf11de 100755
+--- a/vroot.h
++++ b/vroot.h
+@@ -38,8 +38,7 @@
+ #include <X11/Xatom.h>
+ 
+ static Window
+-VirtualRootWindow(dpy, screen)
+-Display *dpy;
++VirtualRootWindow(Display *dpy, int screen)
+ {
+ 	static Display *save_dpy = (Display *)0;
+ 	static int save_screen = -1;
diff --git a/pkgs/by-name/un/unclutter/package.nix b/pkgs/by-name/un/unclutter/package.nix
index 6d2193e42d7e..7e872a562a49 100644
--- a/pkgs/by-name/un/unclutter/package.nix
+++ b/pkgs/by-name/un/unclutter/package.nix
@@ -5,11 +5,11 @@
   libX11,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "unclutter";
   version = "8";
   src = fetchurl {
-    url = "https://www.ibiblio.org/pub/X11/contrib/utilities/unclutter-${version}.tar.gz";
+    url = "https://www.ibiblio.org/pub/X11/contrib/utilities/unclutter-${finalAttrs.version}.tar.gz";
     sha256 = "33a78949a7dedf2e8669ae7b5b2c72067896497820292c96afaa60bb71d1f2a6";
   };
 
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
 
   buildFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
 
+  patches = [ ./gcc14-fix.patch ];
+
   installPhase = ''
     mkdir -pv "$out/bin"
     mkdir -pv "$out/share/man/man1"
@@ -24,7 +26,7 @@ stdenv.mkDerivation rec {
     make DESTDIR="$out" MANPATH="$out/share/man" PREFIX="" install.man
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Hides mouse pointer while not in use";
     longDescription = ''
       Unclutter hides your X mouse cursor when you do not need it, to prevent
@@ -36,9 +38,9 @@ stdenv.mkDerivation rec {
 
           unclutter -idle 1 &
     '';
-    maintainers = with maintainers; [ domenkozar ];
-    platforms = platforms.unix;
+    maintainers = [ lib.maintainers.domenkozar ];
+    platforms = lib.platforms.unix;
     license = lib.licenses.publicDomain;
     mainProgram = "unclutter";
   };
-}
+})
