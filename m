From: "Giulio Cocconi" <coccogiulio8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnu-smalltalk: Numbered the patch
Date: Sun, 26 May 2024 19:37:22 +0000
Message-ID: <314926.patch.d50456ad2850@nixpkgs.nixlore.dev>
In-Reply-To: <314926@nixpkgs.nixlore.dev>
References: <314926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314926/commits/d50456ad28501d8e949bcadf37e5aff634df1c10
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7619c9693e023375b37c91a0634817189e711447)
---
 .../gnu-smalltalk/0000-fix_mkorder.patch      | 21 +++++++++++++++++++
 .../compilers/gnu-smalltalk/default.nix       |  6 +++++-
 .../compilers/gnu-smalltalk/fix_mkorder.patch | 21 -------------------
 3 files changed, 26 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/compilers/gnu-smalltalk/0000-fix_mkorder.patch
 delete mode 100644 pkgs/development/compilers/gnu-smalltalk/fix_mkorder.patch

diff --git a/pkgs/development/compilers/gnu-smalltalk/0000-fix_mkorder.patch b/pkgs/development/compilers/gnu-smalltalk/0000-fix_mkorder.patch
new file mode 100644
index 000000000000..7b6fae2d5f03
--- /dev/null
+++ b/pkgs/development/compilers/gnu-smalltalk/0000-fix_mkorder.patch
@@ -0,0 +1,21 @@
+--- a/packages/gtk/mkorder.awk
++++ b/packages/gtk/mkorder.awk
+@@ -33,6 +33,9 @@
+     paths[1] = "."
+     n_paths = 1
+     n_prefixes = split(_prefixes, prefixes)
++
++	ignored_files = [ "glib/gwin32.h" ]
++
+     split(_libs, libs)
+     split(_files, files)
+     for (i = 1; (i in libs); i++)
+@@ -60,7 +63,7 @@
+
+ function process_file(name, file) {
+     file = find_file(name)
+-    if (file in processed)
++    if ((name in ignored_files) or (file in processed))
+ 	return
+     processed[file] = 1
+     if (file == "")
diff --git a/pkgs/development/compilers/gnu-smalltalk/default.nix b/pkgs/development/compilers/gnu-smalltalk/default.nix
index de54a49c7fd1..c6d910903120 100644
--- a/pkgs/development/compilers/gnu-smalltalk/default.nix
+++ b/pkgs/development/compilers/gnu-smalltalk/default.nix
@@ -25,7 +25,11 @@ in stdenv.mkDerivation rec {
     sha256 = "1k2ssrapfzhngc7bg1zrnd9n2vyxp9c9m70byvsma6wapbvib6l1";
   };
 
-  patches = [ ./fix_mkorder.patch ];
+  patches = [
+    # The awk script incorrectly parsed `glib/glib.h` and was trying to find `glib/gwin32.h`,
+    # that isn't included since we're building only for linux.
+    ./0000-fix_mkorder.patch
+  ];
 
   # The dependencies and their justification are explained at
   # http://smalltalk.gnu.org/download
diff --git a/pkgs/development/compilers/gnu-smalltalk/fix_mkorder.patch b/pkgs/development/compilers/gnu-smalltalk/fix_mkorder.patch
deleted file mode 100644
index 7b6fae2d5f03..000000000000
--- a/pkgs/development/compilers/gnu-smalltalk/fix_mkorder.patch
+++ /dev/null
@@ -1,21 +0,0 @@
---- a/packages/gtk/mkorder.awk
-+++ b/packages/gtk/mkorder.awk
-@@ -33,6 +33,9 @@
-     paths[1] = "."
-     n_paths = 1
-     n_prefixes = split(_prefixes, prefixes)
-+
-+	ignored_files = [ "glib/gwin32.h" ]
-+
-     split(_libs, libs)
-     split(_files, files)
-     for (i = 1; (i in libs); i++)
-@@ -60,7 +63,7 @@
-
- function process_file(name, file) {
-     file = find_file(name)
--    if (file in processed)
-+    if ((name in ignored_files) or (file in processed))
- 	return
-     processed[file] = 1
-     if (file == "")
