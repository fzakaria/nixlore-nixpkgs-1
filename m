From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cnijfilter2: fix build
Date: Fri, 03 Jan 2025 20:03:44 +0000
Message-ID: <370706.patch.0a635bad86cf@nixpkgs.nixlore.dev>
In-Reply-To: <370706@nixpkgs.nixlore.dev>
References: <370706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370706/commits/0a635bad86cfb7f246cf45cff5c99649a27cb690
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cn/cnijfilter2/package.nix                  | 1 +
 pkgs/by-name/cn/cnijfilter2/patches/include-stdlib.patch | 9 +++++++++
 2 files changed, 10 insertions(+)
 create mode 100644 pkgs/by-name/cn/cnijfilter2/patches/include-stdlib.patch

diff --git a/pkgs/by-name/cn/cnijfilter2/package.nix b/pkgs/by-name/cn/cnijfilter2/package.nix
index c040987773cd..6d2d28bf653b 100644
--- a/pkgs/by-name/cn/cnijfilter2/package.nix
+++ b/pkgs/by-name/cn/cnijfilter2/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation {
 
   patches = [
     ./patches/get_protocol.patch
+    ./patches/include-stdlib.patch
   ];
 
   # lgmon3's --enable-libdir flag is used soley for specifying in which
diff --git a/pkgs/by-name/cn/cnijfilter2/patches/include-stdlib.patch b/pkgs/by-name/cn/cnijfilter2/patches/include-stdlib.patch
new file mode 100644
index 000000000000..f66cd7e84936
--- /dev/null
+++ b/pkgs/by-name/cn/cnijfilter2/patches/include-stdlib.patch
@@ -0,0 +1,9 @@
+--- a/lgmon3/src/keytext.c
++++ b/lgmon3/src/keytext.c
+@@ -37,6 +37,7 @@
+ #include <unistd.h>
+ #include <libxml/parser.h>	/* Ver.2.80 */
+ #include <string.h>
++#include <stdlib.h>
+ 
+ #include "keytext.h"
