From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ace-of-penguins: fix build
Date: Sat, 22 Feb 2025 16:53:19 +0000
Message-ID: <384293.patch.03bd3b6b488f@nixpkgs.nixlore.dev>
In-Reply-To: <384293@nixpkgs.nixlore.dev>
References: <384293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384293/commits/03bd3b6b488fc4a7c6ccd79f6f13f3f19adf861b
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: TomaSajt <62384384+TomaSajt@users.noreply.github.com>
---
 .../ac/ace-of-penguins/fix-gcc-14.patch       | 33 +++++++++++++++++++
 pkgs/by-name/ac/ace-of-penguins/package.nix   |  3 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ac/ace-of-penguins/fix-gcc-14.patch

diff --git a/pkgs/by-name/ac/ace-of-penguins/fix-gcc-14.patch b/pkgs/by-name/ac/ace-of-penguins/fix-gcc-14.patch
new file mode 100644
index 000000000000..da3b4b906a64
--- /dev/null
+++ b/pkgs/by-name/ac/ace-of-penguins/fix-gcc-14.patch
@@ -0,0 +1,33 @@
+diff --git a/lib/imagelib.c b/lib/imagelib.c
+index f71b96a..49c7545 100644
+--- a/lib/imagelib.c
++++ b/lib/imagelib.c
+@@ -2,6 +2,7 @@
+ #include <string.h>
+ #include "imagelib.h"
+ #include "cards.h"
++#include <stdlib.h>
+
+ image_list *image_root = 0;
+
+diff --git a/lib/make-imglib.c b/lib/make-imglib.c
+index 84cda12..8edaa0f 100644
+--- a/lib/make-imglib.c
++++ b/lib/make-imglib.c
+@@ -7,6 +7,7 @@
+ #include <dirent.h>
+
+ #include <png.h>
++#include <ctype.h>
+
+ static int verbose = 0;
+ static char *basename = "images";
+@@ -202,7 +203,7 @@ tokenize(char *string)
+   char *rv;
+   if (string) {
+     next = string;
+-    return;
++    return NULL; // this value is unused, so it can be anything
+   }
+   while (*next && !isgraph(*next)) next++;
+   if (!*next) return 0;
diff --git a/pkgs/by-name/ac/ace-of-penguins/package.nix b/pkgs/by-name/ac/ace-of-penguins/package.nix
index d90504c1f769..681c425f514e 100644
--- a/pkgs/by-name/ac/ace-of-penguins/package.nix
+++ b/pkgs/by-name/ac/ace-of-penguins/package.nix
@@ -22,6 +22,9 @@ stdenv.mkDerivation rec {
   patches = [
     # Fixes a bunch of miscompilations in modern environments
     ./fixup-miscompilations.patch
+    # make-imglib.c:205:5: error: 'return' with no value, in function returning non-void [-Wreturn-mismatch]
+    # imagelib.c:109:17: error: implicit declaration of function 'malloc' [-Wimplicit-function-declaration]
+    ./fix-gcc-14.patch
   ];
 
   nativeBuildInputs = [
