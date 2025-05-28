From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinyfugue: fix build
Date: Wed, 28 May 2025 17:37:42 +0000
Message-ID: <411819.patch.0171f786f558@nixpkgs.nixlore.dev>
In-Reply-To: <411819@nixpkgs.nixlore.dev>
References: <411819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411819/commits/0171f786f558927cdef75619dd7e1fdcc46a1500
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ti/tinyfugue/001-darwin-fixes.patch       | 27 -----------
 pkgs/by-name/ti/tinyfugue/fix-build.patch     | 46 +++++++++++++++++++
 pkgs/by-name/ti/tinyfugue/package.nix         |  2 +-
 3 files changed, 47 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/ti/tinyfugue/001-darwin-fixes.patch
 create mode 100644 pkgs/by-name/ti/tinyfugue/fix-build.patch

diff --git a/pkgs/by-name/ti/tinyfugue/001-darwin-fixes.patch b/pkgs/by-name/ti/tinyfugue/001-darwin-fixes.patch
deleted file mode 100644
index 4a65f274f98d..000000000000
--- a/pkgs/by-name/ti/tinyfugue/001-darwin-fixes.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/src/malloc.h b/src/malloc.h
-index cc4d3bf..bbf78cd 100644
---- a/src/malloc.h
-+++ b/src/malloc.h
-@@ -34,6 +34,10 @@ extern int low_memory_warning;
- # define realloc(ptr, size)		mrealloc(NULL, ptr, size)
- # define free(ptr)			mfree(NULL, ptr)
- #else
-+#ifdef __APPLE__
-+    #include <stdlib.h>
-+    #include <sys/types.h>
-+#endif
- # define mmalloc(md, size)		malloc(size)
- # define mcalloc(md, size)		calloc(size)
- # define mrealloc(md, ptr, size)	realloc(ptr, size)
-diff --git a/src/tfio.c b/src/tfio.c
-index 2cd2103..8640f2b 100644
---- a/src/tfio.c
-+++ b/src/tfio.c
-@@ -70,6 +70,7 @@ static void fileputs(const char *str, FILE *fp);
- static void filenputs(const char *str, int n, FILE *fp);
- static void queueputline(conString *line, TFILE *file);
- 
-+extern void    main_loop(void);
- 
- void init_tfio(void)
- {
diff --git a/pkgs/by-name/ti/tinyfugue/fix-build.patch b/pkgs/by-name/ti/tinyfugue/fix-build.patch
new file mode 100644
index 000000000000..f39c9bdbb7d7
--- /dev/null
+++ b/pkgs/by-name/ti/tinyfugue/fix-build.patch
@@ -0,0 +1,46 @@
+diff -ur a/src/malloc.c b/src/malloc.c
+--- a/src/malloc.c
++++ b/src/malloc.c
+@@ -12,7 +12,6 @@
+ #include "signals.h"
+ #include "malloc.h"
+ 
+-caddr_t mmalloc_base = NULL;
+ int low_memory_warning = 0;
+ static char *reserve = NULL;
+ 
+diff -ur a/src/malloc.h b/src/malloc.h
+--- a/src/malloc.h
++++ b/src/malloc.h
+@@ -34,6 +34,8 @@
+ # define realloc(ptr, size)		mrealloc(NULL, ptr, size)
+ # define free(ptr)			mfree(NULL, ptr)
+ #else
++# include <stdlib.h>
++# include <sys/types.h>
+ # define mmalloc(md, size)		malloc(size)
+ # define mcalloc(md, size)		calloc(size)
+ # define mrealloc(md, ptr, size)	realloc(ptr, size)
+diff -ur a/src/socket.c b/src/socket.c
+--- a/src/socket.c
++++ b/src/socket.c
+@@ -2600,7 +2600,7 @@
+ 	    socks_with_lines--;
+ 
+ 	if (line->attrs & (F_TFPROMPT)) {
+-	    incoming_text = line;
++	    incoming_text = (String*)line;
+ 	    handle_prompt(incoming_text, 0, TRUE);
+ 	    continue;
+ 	}
+diff -ur a/src/tfio.c b/src/tfio.c
+--- a/src/tfio.c
++++ b/src/tfio.c
+@@ -70,6 +70,7 @@
+ static void filenputs(const char *str, int n, FILE *fp);
+ static void queueputline(conString *line, TFILE *file);
+ 
++extern void main_loop(void);
+ 
+ void init_tfio(void)
+ {
diff --git a/pkgs/by-name/ti/tinyfugue/package.nix b/pkgs/by-name/ti/tinyfugue/package.nix
index 982e6038592d..f2bfe84940d9 100644
--- a/pkgs/by-name/ti/tinyfugue/package.nix
+++ b/pkgs/by-name/ti/tinyfugue/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    ./001-darwin-fixes.patch
+    ./fix-build.patch
   ];
 
   configureFlags = optional (!sslSupport) "--disable-ssl";
