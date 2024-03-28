From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] gettext: patch to deal with Darwin
Date: Thu, 28 Mar 2024 03:55:11 +0000
Message-ID: <299647.patch.c28c2c802860@nixpkgs.nixlore.dev>
In-Reply-To: <299647@nixpkgs.nixlore.dev>
References: <299647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299647/commits/c28c2c802860877a6291945a4046924dce04f864
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop CoreServices in order to avoid infinite recursion.
---
 .../003-revert-avoid-crash-on-macos-14.patch  | 54 +++++++++++++++++++
 pkgs/by-name/ge/gettext/package.nix           |  9 ++++
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ge/gettext/003-revert-avoid-crash-on-macos-14.patch

diff --git a/pkgs/by-name/ge/gettext/003-revert-avoid-crash-on-macos-14.patch b/pkgs/by-name/ge/gettext/003-revert-avoid-crash-on-macos-14.patch
new file mode 100644
index 000000000000..63ef22898d4b
--- /dev/null
+++ b/pkgs/by-name/ge/gettext/003-revert-avoid-crash-on-macos-14.patch
@@ -0,0 +1,54 @@
+From 2f702ed832b2aa0feaa1948104eb0388943177e6 Mon Sep 17 00:00:00 2001
+From: Weijia Wang <contact@weijia.wang>
+Date: Sun, 7 Jan 2024 01:27:16 +0100
+Subject: [PATCH] Revert "Avoid crash on macOS 14."
+
+This reverts commit 1bcf74a9fa6dcf33645f54a854dc49387e76a40b.
+---
+ gettext-runtime/configure      | 2 +-
+ gettext-runtime/intl/configure | 2 +-
+ gettext-tools/configure        | 2 +-
+ 3 files changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/gettext-runtime/configure b/gettext-runtime/configure
+index 2a376c6..88c9312 100755
+--- a/gettext-runtime/configure
++++ b/gettext-runtime/configure
+@@ -22421,7 +22421,7 @@ printf "%s\n" "#define HAVE_CFLOCALECOPYPREFERREDLANGUAGES 1" >>confdefs.h
+   INTL_MACOSX_LIBS=
+   if test $gt_cv_func_CFPreferencesCopyAppValue = yes \
+      || test $gt_cv_func_CFLocaleCopyPreferredLanguages = yes; then
+-                    INTL_MACOSX_LIBS="-Wl,-framework -Wl,CoreFoundation -Wl,-framework -Wl,CoreServices"
++                    INTL_MACOSX_LIBS="-Wl,-framework -Wl,CoreFoundation"
+   fi
+ 
+ 
+diff --git a/gettext-runtime/intl/configure b/gettext-runtime/intl/configure
+index 8bea363..78f70d7 100755
+--- a/gettext-runtime/intl/configure
++++ b/gettext-runtime/intl/configure
+@@ -17428,7 +17428,7 @@ printf "%s\n" "#define HAVE_CFLOCALECOPYPREFERREDLANGUAGES 1" >>confdefs.h
+   INTL_MACOSX_LIBS=
+   if test $gt_cv_func_CFPreferencesCopyAppValue = yes \
+      || test $gt_cv_func_CFLocaleCopyPreferredLanguages = yes; then
+-                    INTL_MACOSX_LIBS="-Wl,-framework -Wl,CoreFoundation -Wl,-framework -Wl,CoreServices"
++                    INTL_MACOSX_LIBS="-Wl,-framework -Wl,CoreFoundation"
+   fi
+ 
+ 
+diff --git a/gettext-tools/configure b/gettext-tools/configure
+index 5ce6cf1..08f1062 100755
+--- a/gettext-tools/configure
++++ b/gettext-tools/configure
+@@ -25810,7 +25810,7 @@ printf "%s\n" "#define HAVE_CFLOCALECOPYPREFERREDLANGUAGES 1" >>confdefs.h
+   INTL_MACOSX_LIBS=
+   if test $gt_cv_func_CFPreferencesCopyAppValue = yes \
+      || test $gt_cv_func_CFLocaleCopyPreferredLanguages = yes; then
+-                    INTL_MACOSX_LIBS="-Wl,-framework -Wl,CoreFoundation -Wl,-framework -Wl,CoreServices"
++                    INTL_MACOSX_LIBS="-Wl,-framework -Wl,CoreFoundation"
+   fi
+ 
+ 
+-- 
+2.39.3 (Apple Git-145)
+
diff --git a/pkgs/by-name/ge/gettext/package.nix b/pkgs/by-name/ge/gettext/package.nix
index dfc49196df43..c1375bede185 100644
--- a/pkgs/by-name/ge/gettext/package.nix
+++ b/pkgs/by-name/ge/gettext/package.nix
@@ -1,10 +1,12 @@
 { lib
 , bash
+, darwin
 , fetchurl
 , libiconv
 , stdenv
 , xz
 
+, enableCoreServices ? stdenv.isDarwin
 # HACK, see #10874 (and 14664)
 , enableLibiconv ? (!stdenv.isLinux && !stdenv.hostPlatform.isCygwin)
 }:
@@ -29,6 +31,10 @@ stdenv.mkDerivation (finalAttrs: ({
     # fix reproducibile output, in particular in the grub2 build
     # https://savannah.gnu.org/bugs/index.php?59658
     ./002-msginit-do-not-use-pot-creation-date.patch
+  ]
+  ++ lib.optionals enableCoreServices [
+    # prevent infinite recursion for the darwin stdenv
+    ./003-revert-avoid-crash-on-macos-14.patch
   ];
 
   outputs = [ "out" "man" "doc" "info" ];
@@ -68,6 +74,9 @@ stdenv.mkDerivation (finalAttrs: ({
   ]
   ++ lib.optionals enableLibiconv [
     libiconv
+  ]
+  ++ lib.optionals enableCoreServices [
+    darwin.apple_sdk.frameworks.CoreServices
   ];
 
   strictDeps = true;
