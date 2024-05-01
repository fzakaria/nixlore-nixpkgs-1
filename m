From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] simutrans: fetch svn patches rather than vendoring them
Date: Wed, 01 May 2024 23:52:08 +0000
Message-ID: <308395.patch.788c1f1db8cb@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395/commits/788c1f1db8cb10b405ccf7f9d833c39a08ddffb3
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simutrans/package.nix  | 56 ++++++++++++++++++++--
 pkgs/by-name/si/simutrans/r11174.patch | 11 -----
 pkgs/by-name/si/simutrans/r11175.patch | 64 --------------------------
 pkgs/by-name/si/simutrans/r11178.patch | 13 ------
 pkgs/by-name/si/simutrans/r11204.patch | 36 ---------------
 5 files changed, 52 insertions(+), 128 deletions(-)
 delete mode 100644 pkgs/by-name/si/simutrans/r11174.patch
 delete mode 100644 pkgs/by-name/si/simutrans/r11175.patch
 delete mode 100644 pkgs/by-name/si/simutrans/r11178.patch
 delete mode 100644 pkgs/by-name/si/simutrans/r11204.patch

diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index 5a7d00cc474a..b083c619a408 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  subversion,
   fetchsvn,
   fetchzip,
   pkg-config,
@@ -27,6 +28,41 @@ let
 
   fetchzip' = defaults: args: fetchzip (defaults // args);
 
+  fetch-svn-patch =
+    {
+      rev,
+      repo ? "simutrans",
+      url ? "svn://servers.simutrans.org",
+      hash,
+    }:
+    let
+      prev = toString (rev - 1);
+      this = toString rev;
+
+      name = "${repo}-r${this}.patch";
+
+      raw =
+        runCommand name
+          {
+            nativeBuildInputs = [ subversion ];
+            outputHashMode = "recursive";
+            outputHash = hash;
+          }
+          ''
+            svn diff --git ${
+              lib.escapeShellArgs [
+                "${url}@${prev}"
+                "${url}@${this}"
+              ]
+            } > $out
+          '';
+    in
+    # this is necessary to make the patch git-compatible
+    runCommand name { } ''
+      substitute ${raw} $out \
+        --replace-fail "${repo}/trunk/" ""
+    '';
+
   version = "124.0";
 
   src = fetchsvn {
@@ -320,17 +356,29 @@ let
     patches = [
       # The Makefile contains a typo.
       # We need this to build.
-      ./r11174.patch
+      (fetch-svn-patch {
+        rev = 11174;
+        hash = "sha256-6qZGxB2zXgTyKhAYYk/vaLW/waMb/chPZjlA1HYoj2M=";
+      })
       # The implementation of check_and_set_dir() is broken (rejects all user and install directories).
       # We depend on this function to set the user and install directories.
-      ./r11175.patch
+      (fetch-svn-patch {
+        rev = 11175;
+        hash = "sha256-tZz8ztYa0NVkAmLwUxRZdq4tPw5GCe9A4PI3p+cuLms=";
+      })
       # r11175 contains a use-after-free when validating the base directory.
       # I don't think it's exploitable on NixOS, but we should fix it anyway.
-      ./r11178.patch
+      (fetch-svn-patch {
+        rev = 11178;
+        hash = "sha256-kymcjo9rW1yFfYP/5tojCgpRAiqt7NYUJPb5w6937kE=";
+      })
       # The fixed implementation of check_and_set_dir() still has a bug where it doesn't allow nonexistent directories.
       # We need this so that the overridden directories can be created on startup.
       # That can be worked around with `mkdir` in the wrapper but it's better to fix at the source.
-      ./r11204.patch
+      (fetch-svn-patch {
+        rev = 11204;
+        hash = "sha256-iDAeOzlGhUS6kHJGaMtG2Jfq6jgIWpNRqx1ddHiBg/A=";
+      })
       # This is a part of r11273, but not the full patch, since the same revision contains changes unrelated to UPNP.
       # It's necessary because miniupnpc had breaking changes.
       # See also:
diff --git a/pkgs/by-name/si/simutrans/r11174.patch b/pkgs/by-name/si/simutrans/r11174.patch
deleted file mode 100644
index 39fd55665cbd..000000000000
--- a/pkgs/by-name/si/simutrans/r11174.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/Makefile	(revision 11173)
-+++ b/Makefile	(revision 11174)
-@@ -198,7 +198,7 @@
-     endif
-   endif
-   ifdef USE_FONTCONFIG
--    CFLAGS  += -USE_FONTCONFIG
-+    CFLAGS  += -DUSE_FONTCONFIG
-     CFLAGS  += $(shell $(FONTCONFIG_CONFIG) --cflags)
-     LDFLAGS += $(shell $(FONTCONFIG_CONFIG) --libs)
-   endif
diff --git a/pkgs/by-name/si/simutrans/r11175.patch b/pkgs/by-name/si/simutrans/r11175.patch
deleted file mode 100644
index 0608e55c76ab..000000000000
--- a/pkgs/by-name/si/simutrans/r11175.patch
+++ /dev/null
@@ -1,64 +0,0 @@
---- a/src/simutrans/simmain.cc	(revision 11174)
-+++ b/src/simutrans/simmain.cc	(revision 11175)
-@@ -589,6 +589,11 @@
- 			}
- 		}
- 	}
-+	
-+	// create directory and subdirectories
-+	dr_mkdir(env_t::install_dir);
-+	dr_mkdir(env_t::user_dir);
-+    
- 	// set portable, if base dir and user dir were same
- 	not_portable &= strcmp( env_t::user_dir, env_t::base_dir )!=0;
- 
---- a/src/simutrans/sys/simsys.cc	(revision 11174)
-+++ b/src/simutrans/sys/simsys.cc	(revision 11175)
-@@ -379,13 +379,15 @@
- {
- 	if(  path  &&  *path  ) {
- 		bool ok = !dr_chdir(path);
--		FILE * testf = NULL;
--		ok &=  ok  &&  testfile  &&  (testf = fopen(testfile,"r"));
-+		if(testfile) {
-+			FILE* testf = fopen(testfile,"r");
-+			ok = ok && testf;
-+			fclose(testf);
-+		}
- 		if(!ok) {
- 			printf("WARNING: Objects not found in %s \"%s\"!\n",  info, path);
- 		}
- 		else {
--			fclose(testf);
- 			dr_getcwd( result, PATH_MAX-1 );
- 			strcat( result, PATH_SEPARATOR );
- 			return true;
-@@ -532,8 +534,6 @@
- 	}
- #endif
- 
--	// create directory and subdirectories
--	dr_mkdir(buffer);
- 	strcat(buffer, PATH_SEPARATOR);
- 	return buffer;
- }
-@@ -578,8 +578,6 @@
- 	}
- #endif
- 
--	// create directory and subdirectories
--	dr_mkdir(buffer);
- 	strcat(buffer, PATH_SEPARATOR);
- 	return buffer;
- }
---- a/src/simutrans/sys/simsys.h	(revision 11174)
-+++ b/src/simutrans/sys/simsys.h	(revision 11175)
-@@ -163,7 +163,7 @@
- * @param base_dir_arg : command line argument "-set_basedir"
- * @param executable_path : Path to executable (as stored in argv[0])
- */
--bool dr_set_basedir(const char * base_dir_arg, char * executable_path);
-+bool dr_set_basedir(const char *base_dir_arg, char *executable_path);
- 
- /* query home directory */
- char const* dr_query_homedir();
diff --git a/pkgs/by-name/si/simutrans/r11178.patch b/pkgs/by-name/si/simutrans/r11178.patch
deleted file mode 100644
index cf0c0c735b4c..000000000000
--- a/pkgs/by-name/si/simutrans/r11178.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/src/simutrans/sys/simsys.cc	(revision 11177)
-+++ b/src/simutrans/sys/simsys.cc	(revision 11178)
-@@ -382,7 +382,9 @@
- 		if(testfile) {
- 			FILE* testf = fopen(testfile,"r");
- 			ok = ok && testf;
--			fclose(testf);
-+			if(testf) {
-+				fclose(testf);
-+			}
- 		}
- 		if(!ok) {
- 			printf("WARNING: Objects not found in %s \"%s\"!\n",  info, path);
diff --git a/pkgs/by-name/si/simutrans/r11204.patch b/pkgs/by-name/si/simutrans/r11204.patch
deleted file mode 100644
index 0c4cbf13f252..000000000000
--- a/pkgs/by-name/si/simutrans/r11204.patch
+++ /dev/null
@@ -1,36 +0,0 @@
---- a/src/simutrans/sys/simsys.cc	(revision 11203)
-+++ b/src/simutrans/sys/simsys.cc	(revision 11204)
-@@ -4,8 +4,9 @@
-  */
- 
- #include <ctype.h>
-+#include <filesystem>
-+#include <stdio.h>
- #include <stdlib.h>
--#include <stdio.h>
- #include <string.h>
- #include <sys/stat.h>
- #include <sys/types.h>
-@@ -399,7 +400,11 @@
- {
- 	if(  path  &&  *path  ) {
- 		bool ok = !dr_chdir(path);
--		if(testfile) {
-+		// Attempt to create it (if we aren't testing for an existing directory containing a file).
-+		if(!ok && !testfile) {
-+			dr_mkdir(path);
-+			ok = !dr_chdir(path);
-+		} else if(testfile) {
- 			FILE* testf = fopen(testfile,"r");
- 			ok = ok && testf;
- 			if(testf) {
---- a/src/simutrans/sys/simsys.h	(revision 11203)
-+++ b/src/simutrans/sys/simsys.h	(revision 11204)
-@@ -151,6 +151,7 @@
- 
- /**
- * Check if the directory exists and if so set the result variable to it
-+* If the directory doesn't exist previously, it will attempt to create it if testfile is not provided
- * @param path : Path to directory to check
- * @param info : String to provide extra log info
- * @param result : Variable to store the path to directory if it exists
