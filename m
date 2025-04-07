From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] loadwatch: fix build
Date: Mon, 07 Apr 2025 01:15:14 +0000
Message-ID: <396704.patch.7daee97ab78e@nixpkgs.nixlore.dev>
In-Reply-To: <396704@nixpkgs.nixlore.dev>
References: <396704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396704/commits/7daee97ab78e456095c9a58c7cf76b8432bdd23f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix a missing <string.h> include; regenerate configure script to use a
compliant conftest program with explicit main() return type.

Also, modernized the derivation and updated the git repo url.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 .../lo/loadwatch/fix-c99-failure.patch        | 12 ++++++++
 .../missing-kstat-template-autoheader.patch   | 12 ++++++++
 pkgs/by-name/lo/loadwatch/package.nix         | 29 ++++++++++++++-----
 3 files changed, 45 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/lo/loadwatch/fix-c99-failure.patch
 create mode 100644 pkgs/by-name/lo/loadwatch/missing-kstat-template-autoheader.patch

diff --git a/pkgs/by-name/lo/loadwatch/fix-c99-failure.patch b/pkgs/by-name/lo/loadwatch/fix-c99-failure.patch
new file mode 100644
index 000000000000..bb2feba6517b
--- /dev/null
+++ b/pkgs/by-name/lo/loadwatch/fix-c99-failure.patch
@@ -0,0 +1,12 @@
+diff --git a/lw-ctl.c b/lw-ctl.c
+index 236761b..013bd24 100644
+--- a/lw-ctl.c
++++ b/lw-ctl.c
+@@ -4,6 +4,7 @@
+ #include <sys/un.h>
+ #include <errno.h>
+ #include <stdlib.h>
++#include <string.h>
+ 
+ void send_cmd(char *sockname, char *cmd)
+ {
diff --git a/pkgs/by-name/lo/loadwatch/missing-kstat-template-autoheader.patch b/pkgs/by-name/lo/loadwatch/missing-kstat-template-autoheader.patch
new file mode 100644
index 000000000000..861cbdd47306
--- /dev/null
+++ b/pkgs/by-name/lo/loadwatch/missing-kstat-template-autoheader.patch
@@ -0,0 +1,12 @@
+diff --git a/configure.in b/configure.in
+index 4dacc3e..40f8e3f 100644
+--- a/configure.in
++++ b/configure.in
+@@ -8,6 +8,7 @@ AC_PROG_INSTALL
+ 
+ dnl Checks for libraries.
+ AC_CHECK_LIB(elf, elf_begin, [LIBS="$LIBS -lelf"])
++AH_TEMPLATE([HAVE_KSTAT], [Define if kstat is available.])
+ AC_CHECK_LIB(kstat, kstat_open, [AC_DEFINE(HAVE_KSTAT) LIBS="$LIBS -lkstat"])
+ 
+ dnl Checks for header files.
diff --git a/pkgs/by-name/lo/loadwatch/package.nix b/pkgs/by-name/lo/loadwatch/package.nix
index 95990bc5190d..3570b16bee1f 100644
--- a/pkgs/by-name/lo/loadwatch/package.nix
+++ b/pkgs/by-name/lo/loadwatch/package.nix
@@ -2,27 +2,40 @@
   lib,
   stdenv,
   fetchgit,
+  autoreconfHook,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "loadwatch";
   version = "1.1-1-g6d2544c";
 
   src = fetchgit {
-    url = "git://woffs.de/git/fd/loadwatch.git";
-    sha256 = "1bhw5ywvhyb6snidsnllfpdi1migy73wg2gchhsfbcpm8aaz9c9b";
+    url = "https://git.sr.ht/~woffs/loadwatch";
+    hash = "sha256-K7H0lUL1suU0hOyJx8fxL9YQ23WUWt2i1WZ5uLkvHK4=";
     rev = "6d2544c0caaa8a64bbafc3f851e06b8056c30e6e";
   };
 
+  patches = [
+    # autoheader fails when template is not defined
+    ./missing-kstat-template-autoheader.patch
+    # implicit <string.h> not allowed in c99 mode
+    ./fix-c99-failure.patch
+  ];
+
+  nativeBuildInputs = [
+    # conftest program uses main() with implicit return type
+    autoreconfHook
+  ];
+
   installPhase = ''
     mkdir -p $out/bin
     install loadwatch lw-ctl $out/bin
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Run a program using only idle cycles";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ woffs ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ woffs ];
+    platforms = lib.platforms.all;
   };
-}
+})
