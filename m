From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pngnq: fix with gcc 14
Date: Sat, 17 May 2025 17:23:40 +0000
Message-ID: <408055.patch.aed40c740f16@nixpkgs.nixlore.dev>
In-Reply-To: <408055@nixpkgs.nixlore.dev>
References: <408055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408055/commits/aed40c740f1689867c63f36a2e6217170a4cf4b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Various includes are missing.
The zlib include was being patched in before.
The string include is now needed with gcc 14.

(cherry picked from commit f433407a6815d61dc60bfbff381012d1feb43e46)
---
 pkgs/by-name/pn/pngnq/missing-includes.patch | 17 +++++++++++++++++
 pkgs/by-name/pn/pngnq/package.nix            | 12 ++++++++----
 2 files changed, 25 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/pn/pngnq/missing-includes.patch

diff --git a/pkgs/by-name/pn/pngnq/missing-includes.patch b/pkgs/by-name/pn/pngnq/missing-includes.patch
new file mode 100644
index 000000000000..2b605a50fca7
--- /dev/null
+++ b/pkgs/by-name/pn/pngnq/missing-includes.patch
@@ -0,0 +1,17 @@
+diff --git a/src/rwpng.c b/src/rwpng.c
+index aaa21fc..11d698f 100644
+--- a/src/rwpng.c
++++ b/src/rwpng.c
+@@ -30,10 +30,12 @@
+   ---------------------------------------------------------------------------*/
+ 
+ #include <stdio.h>
++#include <string.h>
+ #include <stdlib.h>
+ 
+ #include "png.h"        /* libpng header; includes zlib.h */
+ #include "rwpng.h"      /* typedefs, common macros, public prototypes */
++#include <zlib.h>
+ 
+ /* future versions of libpng will provide this macro: */
+ /* GRR NOTUSED */
diff --git a/pkgs/by-name/pn/pngnq/package.nix b/pkgs/by-name/pn/pngnq/package.nix
index c418ecbb9ecd..23f4a6e0a248 100644
--- a/pkgs/by-name/pn/pngnq/package.nix
+++ b/pkgs/by-name/pn/pngnq/package.nix
@@ -16,16 +16,20 @@ stdenv.mkDerivation rec {
     sha256 = "1qmnnl846agg55i7h4vmrn11lgb8kg6gvs8byqz34bdkjh5gwiy1";
   };
 
+  patches = [
+    ./missing-includes.patch
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=incompatible-pointer-types"
+  ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libpng
     zlib
   ];
 
-  patchPhase = ''
-    sed -i '/png.h/a \#include <zlib.h>' src/rwpng.c
-  '';
-
   meta = with lib; {
     homepage = "https://pngnq.sourceforge.net/";
     description = "PNG quantizer";
