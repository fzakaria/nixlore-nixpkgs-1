From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdbm: backport upstream fix for musl
Date: Thu, 24 Apr 2025 21:28:13 +0000
Message-ID: <401563.patch.8cd77b42db60@nixpkgs.nixlore.dev>
In-Reply-To: <401563@nixpkgs.nixlore.dev>
References: <401563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401563/commits/8cd77b42db60c055f7275744779564cab2216e8a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdbm/package.nix              |  1 +
 .../gd/gdbm/upstream-musl-ssize_t-fix.patch   | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/gd/gdbm/upstream-musl-ssize_t-fix.patch

diff --git a/pkgs/by-name/gd/gdbm/package.nix b/pkgs/by-name/gd/gdbm/package.nix
index 8edf67ea8926..45707a5a4d4b 100644
--- a/pkgs/by-name/gd/gdbm/package.nix
+++ b/pkgs/by-name/gd/gdbm/package.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Remove on next release.
     ./upstream-darwin-clock-nanosleep-fix.patch
     ./upstream-lockwait-test-fixes.patch
+    ./upstream-musl-ssize_t-fix.patch
   ];
 
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
diff --git a/pkgs/by-name/gd/gdbm/upstream-musl-ssize_t-fix.patch b/pkgs/by-name/gd/gdbm/upstream-musl-ssize_t-fix.patch
new file mode 100644
index 000000000000..79f5b3b16eef
--- /dev/null
+++ b/pkgs/by-name/gd/gdbm/upstream-musl-ssize_t-fix.patch
@@ -0,0 +1,25 @@
+From 39ef0347f78ef691c9ad815360198f577043ce4c Mon Sep 17 00:00:00 2001
+From: Sergey Poznyakoff <gray@gnu.org>
+Date: Mon, 24 Mar 2025 07:56:00 +0200
+Subject: Add missing include
+
+* tools/gdbmapp.h: Include sys/types.h
+---
+ tools/gdbmapp.h | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/tools/gdbmapp.h b/tools/gdbmapp.h
+index 3ea826b..e20253a 100644
+--- a/tools/gdbmapp.h
++++ b/tools/gdbmapp.h
+@@ -16,6 +16,7 @@
+ 
+ #include <stdlib.h>
+ #include <stdarg.h>
++#include <sys/types.h>
+ #include "gettext.h"
+ #ifdef HAVE_LOCALE_H
+ # include <locale.h>
+-- 
+cgit v1.1
+
