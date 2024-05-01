From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] simutrans: replace homegrown patch that has been merged upstream
Date: Wed, 01 May 2024 23:52:03 +0000
Message-ID: <308395.patch.3744e6218e4f@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395/commits/3744e6218e4f29138f5a5d0070fc22de0956b6e4
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simutrans/fix-dirs.patch | 55 --------------------
 pkgs/by-name/si/simutrans/package.nix    | 14 ++++--
 pkgs/by-name/si/simutrans/r11174.patch   |  2 +-
 pkgs/by-name/si/simutrans/r11175.patch   | 64 ++++++++++++++++++++++++
 pkgs/by-name/si/simutrans/r11178.patch   | 13 +++++
 5 files changed, 89 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/by-name/si/simutrans/fix-dirs.patch
 create mode 100644 pkgs/by-name/si/simutrans/r11175.patch
 create mode 100644 pkgs/by-name/si/simutrans/r11178.patch

diff --git a/pkgs/by-name/si/simutrans/fix-dirs.patch b/pkgs/by-name/si/simutrans/fix-dirs.patch
deleted file mode 100644
index e141a354ebbc..000000000000
--- a/pkgs/by-name/si/simutrans/fix-dirs.patch
+++ /dev/null
@@ -1,55 +0,0 @@
-diff -ur a/src/simutrans/simmain.cc b/src/simutrans/simmain.cc
---- a/src/simutrans/simmain.cc
-+++ b/src/simutrans/simmain.cc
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
-diff -ur a/src/simutrans/sys/simsys.cc b/src/simutrans/sys/simsys.cc
---- a/src/simutrans/sys/simsys.cc
-+++ b/src/simutrans/sys/simsys.cc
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
diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index cf1a69afa471..b56f8bb0a72b 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -293,11 +293,19 @@ let
 
     sourceRoot = "simutrans-r${src.rev}/trunk";
 
+    # We're building from the stable revision, but we still need to apply some patches.
+    # These patches are all merged upstream. Generate them with `svn diff -r ${x-1}:${x}`.
+    # We're *not* building a newer revision because multiplayer compatibility depends on the revision number.
     patches = [
-      # The Makefile contains a typo. Already fixed upstream.
+      # The Makefile contains a typo.
+      # We need this to build.
       ./r11174.patch
-      # The implementation of check_and_set_dir() is broken. This patch has been submitted upstream.
-      ./fix-dirs.patch
+      # The implementation of check_and_set_dir() is broken.
+      # We depend on this function to set the user and install directories.
+      ./r11175.patch
+      # r11175 contains a use-after-free when validating the base directory.
+      # I don't think it's exploitable on NixOS, but we should fix it anyway.
+      ./r11178.patch
     ];
 
     nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/si/simutrans/r11174.patch b/pkgs/by-name/si/simutrans/r11174.patch
index 6cf536feaafb..39fd55665cbd 100644
--- a/pkgs/by-name/si/simutrans/r11174.patch
+++ b/pkgs/by-name/si/simutrans/r11174.patch
@@ -8,4 +8,4 @@
 +    CFLAGS  += -DUSE_FONTCONFIG
      CFLAGS  += $(shell $(FONTCONFIG_CONFIG) --cflags)
      LDFLAGS += $(shell $(FONTCONFIG_CONFIG) --libs)
-   endif
\ No newline at end of file
+   endif
diff --git a/pkgs/by-name/si/simutrans/r11175.patch b/pkgs/by-name/si/simutrans/r11175.patch
new file mode 100644
index 000000000000..0608e55c76ab
--- /dev/null
+++ b/pkgs/by-name/si/simutrans/r11175.patch
@@ -0,0 +1,64 @@
+--- a/src/simutrans/simmain.cc	(revision 11174)
++++ b/src/simutrans/simmain.cc	(revision 11175)
+@@ -589,6 +589,11 @@
+ 			}
+ 		}
+ 	}
++	
++	// create directory and subdirectories
++	dr_mkdir(env_t::install_dir);
++	dr_mkdir(env_t::user_dir);
++    
+ 	// set portable, if base dir and user dir were same
+ 	not_portable &= strcmp( env_t::user_dir, env_t::base_dir )!=0;
+ 
+--- a/src/simutrans/sys/simsys.cc	(revision 11174)
++++ b/src/simutrans/sys/simsys.cc	(revision 11175)
+@@ -379,13 +379,15 @@
+ {
+ 	if(  path  &&  *path  ) {
+ 		bool ok = !dr_chdir(path);
+-		FILE * testf = NULL;
+-		ok &=  ok  &&  testfile  &&  (testf = fopen(testfile,"r"));
++		if(testfile) {
++			FILE* testf = fopen(testfile,"r");
++			ok = ok && testf;
++			fclose(testf);
++		}
+ 		if(!ok) {
+ 			printf("WARNING: Objects not found in %s \"%s\"!\n",  info, path);
+ 		}
+ 		else {
+-			fclose(testf);
+ 			dr_getcwd( result, PATH_MAX-1 );
+ 			strcat( result, PATH_SEPARATOR );
+ 			return true;
+@@ -532,8 +534,6 @@
+ 	}
+ #endif
+ 
+-	// create directory and subdirectories
+-	dr_mkdir(buffer);
+ 	strcat(buffer, PATH_SEPARATOR);
+ 	return buffer;
+ }
+@@ -578,8 +578,6 @@
+ 	}
+ #endif
+ 
+-	// create directory and subdirectories
+-	dr_mkdir(buffer);
+ 	strcat(buffer, PATH_SEPARATOR);
+ 	return buffer;
+ }
+--- a/src/simutrans/sys/simsys.h	(revision 11174)
++++ b/src/simutrans/sys/simsys.h	(revision 11175)
+@@ -163,7 +163,7 @@
+ * @param base_dir_arg : command line argument "-set_basedir"
+ * @param executable_path : Path to executable (as stored in argv[0])
+ */
+-bool dr_set_basedir(const char * base_dir_arg, char * executable_path);
++bool dr_set_basedir(const char *base_dir_arg, char *executable_path);
+ 
+ /* query home directory */
+ char const* dr_query_homedir();
diff --git a/pkgs/by-name/si/simutrans/r11178.patch b/pkgs/by-name/si/simutrans/r11178.patch
new file mode 100644
index 000000000000..cf0c0c735b4c
--- /dev/null
+++ b/pkgs/by-name/si/simutrans/r11178.patch
@@ -0,0 +1,13 @@
+--- a/src/simutrans/sys/simsys.cc	(revision 11177)
++++ b/src/simutrans/sys/simsys.cc	(revision 11178)
+@@ -382,7 +382,9 @@
+ 		if(testfile) {
+ 			FILE* testf = fopen(testfile,"r");
+ 			ok = ok && testf;
+-			fclose(testf);
++			if(testf) {
++				fclose(testf);
++			}
+ 		}
+ 		if(!ok) {
+ 			printf("WARNING: Objects not found in %s \"%s\"!\n",  info, path);
