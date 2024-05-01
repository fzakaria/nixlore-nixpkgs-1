From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] simutrans: apply r11204 because it was still broken
Date: Wed, 01 May 2024 23:52:05 +0000
Message-ID: <308395.patch.017ca7594124@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395/commits/017ca7594124c7006470141cd96ab196e91e588e
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simutrans/package.nix  |  7 ++++-
 pkgs/by-name/si/simutrans/r11204.patch | 36 ++++++++++++++++++++++++++
 2 files changed, 42 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/si/simutrans/r11204.patch

diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index 99550f8d7c14..84fd0e6cae22 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -315,17 +315,22 @@ let
 
     # We're building from the stable revision, but we still need to apply some patches.
     # These patches are all merged upstream. Generate them with `svn diff -r ${x-1}:${x}`.
+    # Modified by hand to be prefixed with `a/` and `b/` and exclude the svn "Index:" line.
     # We're *not* building a newer revision because multiplayer compatibility depends on the revision number.
     patches = [
       # The Makefile contains a typo.
       # We need this to build.
       ./r11174.patch
-      # The implementation of check_and_set_dir() is broken.
+      # The implementation of check_and_set_dir() is broken (rejects all user and install directories).
       # We depend on this function to set the user and install directories.
       ./r11175.patch
       # r11175 contains a use-after-free when validating the base directory.
       # I don't think it's exploitable on NixOS, but we should fix it anyway.
       ./r11178.patch
+      # The fixed implementation of check_and_set_dir() still has a bug where it doesn't allow nonexistent directories.
+      # We need this so that the overridden directories can be created on startup.
+      # That can be worked around with `mkdir` in the wrapper but it's better to fix at the srouce.
+      ./r11204.patch
     ];
 
     nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/si/simutrans/r11204.patch b/pkgs/by-name/si/simutrans/r11204.patch
new file mode 100644
index 000000000000..0c4cbf13f252
--- /dev/null
+++ b/pkgs/by-name/si/simutrans/r11204.patch
@@ -0,0 +1,36 @@
+--- a/src/simutrans/sys/simsys.cc	(revision 11203)
++++ b/src/simutrans/sys/simsys.cc	(revision 11204)
+@@ -4,8 +4,9 @@
+  */
+ 
+ #include <ctype.h>
++#include <filesystem>
++#include <stdio.h>
+ #include <stdlib.h>
+-#include <stdio.h>
+ #include <string.h>
+ #include <sys/stat.h>
+ #include <sys/types.h>
+@@ -399,7 +400,11 @@
+ {
+ 	if(  path  &&  *path  ) {
+ 		bool ok = !dr_chdir(path);
+-		if(testfile) {
++		// Attempt to create it (if we aren't testing for an existing directory containing a file).
++		if(!ok && !testfile) {
++			dr_mkdir(path);
++			ok = !dr_chdir(path);
++		} else if(testfile) {
+ 			FILE* testf = fopen(testfile,"r");
+ 			ok = ok && testf;
+ 			if(testf) {
+--- a/src/simutrans/sys/simsys.h	(revision 11203)
++++ b/src/simutrans/sys/simsys.h	(revision 11204)
+@@ -151,6 +151,7 @@
+ 
+ /**
+ * Check if the directory exists and if so set the result variable to it
++* If the directory doesn't exist previously, it will attempt to create it if testfile is not provided
+ * @param path : Path to directory to check
+ * @param info : String to provide extra log info
+ * @param result : Variable to store the path to directory if it exists
