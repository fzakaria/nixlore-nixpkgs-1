From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] gettext: backport upstream memory safety fix
Date: Tue, 15 Jul 2025 10:58:51 +0000
Message-ID: <425387.patch.fc7352a9b961@nixpkgs.nixlore.dev>
In-Reply-To: <425387@nixpkgs.nixlore.dev>
References: <425387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425387/commits/fc7352a9b961f599e0f6ac8880bb43b8bfb4b604
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes building perlPackages.Po4a on musl.  While we haven't seen
it with Glibc, I have no reason to believe the bug is musl-specific.

Fixes: 74042ae1cd5b ("gettext: 0.22.5 -> 0.25")
---
 .../development/libraries/gettext/default.nix |  1 +
 .../libraries/gettext/memory-safety.patch     | 44 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/libraries/gettext/memory-safety.patch

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index e43e44c5ff35..9465e2df505e 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
     # fix reproducibile output, in particular in the grub2 build
     # https://savannah.gnu.org/bugs/index.php?59658
     ./0001-msginit-Do-not-use-POT-Creation-Date.patch
+    ./memory-safety.patch
   ];
 
   outputs = [
diff --git a/pkgs/development/libraries/gettext/memory-safety.patch b/pkgs/development/libraries/gettext/memory-safety.patch
new file mode 100644
index 000000000000..8c6c9f5e5052
--- /dev/null
+++ b/pkgs/development/libraries/gettext/memory-safety.patch
@@ -0,0 +1,44 @@
+From: Bruno Haible <bruno@clisp.org>
+Date: Mon, 7 Jul 2025 07:02:41 +0000 (+0200)
+Subject: xgettext: Perl: Fix bug with comment lines longer than 1024 (regr. 2024-09-26).
+X-Git-Url: https://gitweb.git.savannah.gnu.org/gitweb/?p=gettext.git;a=commitdiff_plain;h=f98de965a08d1883a46ba5411922b54cc5125f14
+
+xgettext: Perl: Fix bug with comment lines longer than 1024 (regr. 2024-09-26).
+
+Reported by Alyssa Ross <hi@alyssa.is> in
+<https://lists.gnu.org/archive/html/bug-gettext/2025-07/msg00009.html>.
+
+* gettext-tools/src/x-perl.c (phase2_getc): Move the sb_free call until after
+the savable_comment_add call.
+---
+
+diff --git a/gettext-tools/src/x-perl.c b/gettext-tools/src/x-perl.c
+index d3aa50476..312fef371 100644
+--- a/gettext-tools/src/x-perl.c
++++ b/gettext-tools/src/x-perl.c
+@@ -558,7 +558,6 @@ phase2_getc (struct perl_extractor *xp)
+ {
+   int lineno;
+   int c;
+-  char *utf8_string;
+ 
+   c = phase1_getc (xp);
+   if (c == '#')
+@@ -587,12 +586,13 @@ phase2_getc (struct perl_extractor *xp)
+           sb_xappend1 (&buffer, c);
+         }
+       /* Convert it to UTF-8.  */
+-      utf8_string =
+-        from_current_source_encoding (sb_xcontents_c (&buffer), lc_comment,
++      const char *contents = sb_xcontents_c (&buffer);
++      char *utf8_contents =
++        from_current_source_encoding (contents, lc_comment,
+                                       logical_file_name, lineno);
+-      sb_free (&buffer);
+       /* Save it until we encounter the corresponding string.  */
+-      savable_comment_add (utf8_string);
++      savable_comment_add (utf8_contents);
++      sb_free (&buffer);
+       xp->last_comment_line = lineno;
+     }
+   return c;
