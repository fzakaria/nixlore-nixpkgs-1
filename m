From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] gettext: rename patches
Date: Thu, 28 Mar 2024 03:55:10 +0000
Message-ID: <299647.patch.63675b3bb8ba@nixpkgs.nixlore.dev>
In-Reply-To: <299647@nixpkgs.nixlore.dev>
References: <299647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299647/commits/63675b3bb8bab9d64b3b213c04dac976faa01270
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Canonicalizing" them to be read in ASCIIbetical order.
---
 ...msginit-Do-not-use-POT-Creation-Date.patch | 32 -------------------
 .../ge/gettext/001-absolute-paths.diff        | 21 ++++++++++++
 ...msginit-do-not-use-pot-creation-date.patch | 32 +++++++++++++++++++
 pkgs/by-name/ge/gettext/absolute-paths.diff   | 21 ------------
 pkgs/by-name/ge/gettext/package.nix           |  5 +--
 5 files changed, 56 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/ge/gettext/0001-msginit-Do-not-use-POT-Creation-Date.patch
 create mode 100644 pkgs/by-name/ge/gettext/001-absolute-paths.diff
 create mode 100644 pkgs/by-name/ge/gettext/002-msginit-do-not-use-pot-creation-date.patch
 delete mode 100644 pkgs/by-name/ge/gettext/absolute-paths.diff

diff --git a/pkgs/by-name/ge/gettext/0001-msginit-Do-not-use-POT-Creation-Date.patch b/pkgs/by-name/ge/gettext/0001-msginit-Do-not-use-POT-Creation-Date.patch
deleted file mode 100644
index eea9dc6e0378..000000000000
--- a/pkgs/by-name/ge/gettext/0001-msginit-Do-not-use-POT-Creation-Date.patch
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
diff --git a/pkgs/by-name/ge/gettext/001-absolute-paths.diff b/pkgs/by-name/ge/gettext/001-absolute-paths.diff
new file mode 100644
index 000000000000..af37f61a9a41
--- /dev/null
+++ b/pkgs/by-name/ge/gettext/001-absolute-paths.diff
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
diff --git a/pkgs/by-name/ge/gettext/002-msginit-do-not-use-pot-creation-date.patch b/pkgs/by-name/ge/gettext/002-msginit-do-not-use-pot-creation-date.patch
new file mode 100644
index 000000000000..eea9dc6e0378
--- /dev/null
+++ b/pkgs/by-name/ge/gettext/002-msginit-do-not-use-pot-creation-date.patch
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
deleted file mode 100644
index af37f61a9a41..000000000000
--- a/pkgs/by-name/ge/gettext/absolute-paths.diff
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
diff --git a/pkgs/by-name/ge/gettext/package.nix b/pkgs/by-name/ge/gettext/package.nix
index 1abcb2a94c2f..dfc49196df43 100644
--- a/pkgs/by-name/ge/gettext/package.nix
+++ b/pkgs/by-name/ge/gettext/package.nix
@@ -24,10 +24,11 @@ stdenv.mkDerivation (finalAttrs: ({
   };
 
   patches = [
-    ./absolute-paths.diff
+    # Parameterize some tools to their absolute paths in gettext.sh.in
+    ./001-absolute-paths.diff
     # fix reproducibile output, in particular in the grub2 build
     # https://savannah.gnu.org/bugs/index.php?59658
-    ./0001-msginit-Do-not-use-POT-Creation-Date.patch
+    ./002-msginit-do-not-use-pot-creation-date.patch
   ];
 
   outputs = [ "out" "man" "doc" "info" ];
