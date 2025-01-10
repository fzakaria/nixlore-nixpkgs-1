From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zgv: fix GCC 14 build
Date: Fri, 10 Jan 2025 18:17:59 +0000
Message-ID: <372721.patch.55fd2e6ebf0c@nixpkgs.nixlore.dev>
In-Reply-To: <372721@nixpkgs.nixlore.dev>
References: <372721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372721/commits/55fd2e6ebf0ccdaf3d00e73c64414a217f1e4564
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/zgv/add-include.patch | 11 +++++++++++
 pkgs/applications/graphics/zgv/default.nix       |  1 +
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/applications/graphics/zgv/add-include.patch

diff --git a/pkgs/applications/graphics/zgv/add-include.patch b/pkgs/applications/graphics/zgv/add-include.patch
new file mode 100644
index 000000000000..2d6d1b90c960
--- /dev/null
+++ b/pkgs/applications/graphics/zgv/add-include.patch
@@ -0,0 +1,11 @@
+diff --git a/src/modesel.c b/src/modesel.c
+--- src/modesel.c
++++ src/modesel.c
+@@ -6,6 +6,7 @@
+  */
+ 
+ #include <stdio.h>
++#include <stdlib.h>
+ #include "zgv_io.h"
+ #include "readnbkey.h"
+ #include "modesel.h"
diff --git a/pkgs/applications/graphics/zgv/default.nix b/pkgs/applications/graphics/zgv/default.nix
index 457d233176b9..25690e80480a 100644
--- a/pkgs/applications/graphics/zgv/default.nix
+++ b/pkgs/applications/graphics/zgv/default.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
   ];
 
   patches = [
+    ./add-include.patch
     (fetchpatch {
       url = "https://foss.aueb.gr/mirrors/linux/gentoo/media-gfx/zgv/files/zgv-5.9-libpng15.patch";
       sha256 = "1blw9n04c28bnwcmcn64si4f5zpg42s8yn345js88fyzi9zm19xw";
