From: "Giulio Cocconi" <coccogiulio8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnu-smalltalk: fix-build
Date: Sun, 26 May 2024 19:37:21 +0000
Message-ID: <314926.patch.9851bd8f4ea8@nixpkgs.nixlore.dev>
In-Reply-To: <314926@nixpkgs.nixlore.dev>
References: <314926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314926/commits/9851bd8f4ea88c890ba96c72bf25b87966d0ebaa
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 577e785181be148e46b067c57efcaa78448e4e09)
---
 .../compilers/gnu-smalltalk/default.nix       |  2 ++
 .../compilers/gnu-smalltalk/fix_mkorder.patch | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/compilers/gnu-smalltalk/fix_mkorder.patch

diff --git a/pkgs/development/compilers/gnu-smalltalk/default.nix b/pkgs/development/compilers/gnu-smalltalk/default.nix
index 1caf96c715cb..de54a49c7fd1 100644
--- a/pkgs/development/compilers/gnu-smalltalk/default.nix
+++ b/pkgs/development/compilers/gnu-smalltalk/default.nix
@@ -25,6 +25,8 @@ in stdenv.mkDerivation rec {
     sha256 = "1k2ssrapfzhngc7bg1zrnd9n2vyxp9c9m70byvsma6wapbvib6l1";
   };
 
+  patches = [ ./fix_mkorder.patch ];
+
   # The dependencies and their justification are explained at
   # http://smalltalk.gnu.org/download
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/development/compilers/gnu-smalltalk/fix_mkorder.patch b/pkgs/development/compilers/gnu-smalltalk/fix_mkorder.patch
new file mode 100644
index 000000000000..7b6fae2d5f03
--- /dev/null
+++ b/pkgs/development/compilers/gnu-smalltalk/fix_mkorder.patch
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
