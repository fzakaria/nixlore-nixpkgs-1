From: "Manuel Frischknecht" <manuel.frischknecht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mikutter: fix build against current glib
Date: Sat, 02 Dec 2023 14:40:10 +0000
Message-ID: <271685.patch.24e153644e44@nixpkgs.nixlore.dev>
In-Reply-To: <271685@nixpkgs.nixlore.dev>
References: <271685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271685/commits/24e153644e449e2d8212f3b7029a0e2e4da49a72
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When compiled against current versions of glib,
the `glib2` gem in `ruby-gnome` fails to build because
of a duplicated declaration of the function
`g_bookmark_file_get_type`.

This has already been fixed upstream [1] [2], but the
respective patch needs a small adjustment to the path
of the affected source file in order to work with
`mikutter`'s gemset declaration.

[1]: https://github.com/ruby-gnome/ruby-gnome/commit/396d2d377bd85d9bdd73b26210e323129deea1f4
[2]: https://github.com/ruby-gnome/ruby-gnome/issues/1547
---
 .../mikutter/deps/gemset.nix                  | 13 ++++++++++++
 ...-fix-duplicated-function-declaration.patch | 21 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/mikutter/deps/ruby-glib2-fix-duplicated-function-declaration.patch

diff --git a/pkgs/applications/networking/instant-messengers/mikutter/deps/gemset.nix b/pkgs/applications/networking/instant-messengers/mikutter/deps/gemset.nix
index b45a36c6fec0..32edd9672d28 100644
--- a/pkgs/applications/networking/instant-messengers/mikutter/deps/gemset.nix
+++ b/pkgs/applications/networking/instant-messengers/mikutter/deps/gemset.nix
@@ -129,6 +129,19 @@
       type = "gem";
     };
     version = "3.4.1";
+    dontBuild = false;
+    patches = [
+      # This patch fixes a duplicated declaration of `g_bookmark_file_get_type`
+      # that has been fixed upstream [1] [2]. Note that the source file paths
+      # in the patch file don't exactly match the upstream repo, which is why
+      # we cannot simply fetch the patch from GitHub.
+      #
+      # Can be removed with v. >= 4.1.2
+      #
+      # [1]: https://github.com/ruby-gnome/ruby-gnome/commit/396d2d377bd85d9bdd73b26210e323129deea1f4
+      # [2]: https://github.com/ruby-gnome/ruby-gnome/issues/1547
+      ./ruby-glib2-fix-duplicated-function-declaration.patch
+    ];
   };
   gobject-introspection = {
     dependencies = ["glib2"];
diff --git a/pkgs/applications/networking/instant-messengers/mikutter/deps/ruby-glib2-fix-duplicated-function-declaration.patch b/pkgs/applications/networking/instant-messengers/mikutter/deps/ruby-glib2-fix-duplicated-function-declaration.patch
new file mode 100644
index 000000000000..f4239873c3ea
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/mikutter/deps/ruby-glib2-fix-duplicated-function-declaration.patch
@@ -0,0 +1,21 @@
+This patch was adapted from:
+https://github.com/ruby-gnome/ruby-gnome/commit/396d2d377bd85d9bdd73b26210e323129deea1f4.patch
+
+--- a/ext/glib2/rbglib_bookmarkfile.c
++++ b/ext/glib2/rbglib_bookmarkfile.c
+@@ -21,6 +21,7 @@
+ 
+ #include "rbgprivate.h"
+ 
++#ifndef G_TYPE_BOOKMARK_FILE
+ /************************************************/
+ static GBookmarkFile*
+ bookmarkfile_copy(const GBookmarkFile* file)
+@@ -48,6 +49,7 @@ g_bookmark_file_get_type(void)
+ /************************************************/
+ 
+ #define G_TYPE_BOOKMARK_FILE (g_bookmark_file_get_type())
++#endif
+ 
+ #define RG_TARGET_NAMESPACE cBookmarkFile
+ #define _SELF(self) ((GBookmarkFile*)(RVAL2BOXED(self, G_TYPE_BOOKMARK_FILE)))
