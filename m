From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ace-of-penguins: fix build & modernize
Date: Sun, 23 Feb 2025 11:45:51 +0000
Message-ID: <384293.rc1966752986@nixpkgs.nixlore.dev>
In-Reply-To: <384293.patch.0c5a1032173c@nixpkgs.nixlore.dev>
References: <384293@nixpkgs.nixlore.dev> <384293.patch.0c5a1032173c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384293#discussion_r1966752986
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/ace-of-penguins/package.nix b/pkgs/by-name/ac/ace-of-penguins/package.nix
> @@ -24,6 +24,14 @@ stdenv.mkDerivation rec {
> [...]
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    # Function are declared after they are used in the file, this is error since gcc-14.
> +    #   imagelib.c:109:17: error: implicit declaration of function 'malloc' [-Wimplicit-function-declaration]
> +    "-Wno-error=implicit-function-declaration"
> +    #   /make-imglib.c:205:5: error: 'return' with no value, in function returning non-void [-Wreturn-mismatch]
> +    "-Wno-error=return-mismatch"
> +  ];
> +

I have also made patch file that fixes these errors:
```patch
diff --git a/lib/imagelib.c b/lib/imagelib.c
index f71b96a..49c7545 100644
--- a/lib/imagelib.c
+++ b/lib/imagelib.c
@@ -2,6 +2,7 @@
 #include <string.h>
 #include "imagelib.h"
 #include "cards.h"
+#include <stdlib.h>
 
 image_list *image_root = 0;
 
diff --git a/lib/make-imglib.c b/lib/make-imglib.c
index 84cda12..8edaa0f 100644
--- a/lib/make-imglib.c
+++ b/lib/make-imglib.c
@@ -7,6 +7,7 @@
 #include <dirent.h>
 
 #include <png.h>
+#include <ctype.h>
 
 static int verbose = 0;
 static char *basename = "images";
@@ -202,7 +203,7 @@ tokenize(char *string)
   char *rv;
   if (string) {
     next = string;
-    return;
+    return NULL; // this value is unused, so it can be anything
   }
   while (*next && !isgraph(*next)) next++;
   if (!*next) return 0;
```
Using `-Wno-error` is also a solution, though it's a bit more hacky.

Not sure which of the two solutions is the better one, since this software is very old.
