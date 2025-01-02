From: =?utf-8?q?Martin_Erts=C3=A5s?= <martiert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cnijfilter2: Add patch for missing include in keytext.c
Date: Thu, 02 Jan 2025 08:24:44 +0000
Message-ID: <370156.patch.b14796d9aaa7@nixpkgs.nixlore.dev>
In-Reply-To: <370156@nixpkgs.nixlore.dev>
References: <370156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370156/commits/b14796d9aaa7694759581b8451c3e58955f2e0fb
X-GitHub-Login: martiert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

keytext.c uses malloc and free, but without the include. This broke when
the packages was moved to pkgs/by-name and everyone had to rebuild it
---
 pkgs/by-name/cn/cnijfilter2/package.nix              |  1 +
 .../cn/cnijfilter2/patches/include_stdlib.patch      | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/cn/cnijfilter2/patches/include_stdlib.patch

diff --git a/pkgs/by-name/cn/cnijfilter2/package.nix b/pkgs/by-name/cn/cnijfilter2/package.nix
index c040987773cd..aba60a22a66d 100644
--- a/pkgs/by-name/cn/cnijfilter2/package.nix
+++ b/pkgs/by-name/cn/cnijfilter2/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation {
 
   patches = [
     ./patches/get_protocol.patch
+    ./patches/include_stdlib.patch
   ];
 
   # lgmon3's --enable-libdir flag is used soley for specifying in which
diff --git a/pkgs/by-name/cn/cnijfilter2/patches/include_stdlib.patch b/pkgs/by-name/cn/cnijfilter2/patches/include_stdlib.patch
new file mode 100644
index 000000000000..2d053511a16f
--- /dev/null
+++ b/pkgs/by-name/cn/cnijfilter2/patches/include_stdlib.patch
@@ -0,0 +1,12 @@
+Only in b/lgmon3/src: .ccls-cache
+diff --color -ur a/lgmon3/src/keytext.c b/lgmon3/src/keytext.c
+--- a/lgmon3/src/keytext.c	2022-01-08 02:16:35.000000000 +0100
++++ b/lgmon3/src/keytext.c	2025-01-02 09:09:18.795934055 +0100
+@@ -37,6 +37,7 @@
+ #include <unistd.h>
+ #include <libxml/parser.h>	/* Ver.2.80 */
+ #include <string.h>
++#include <stdlib.h>
+ 
+ #include "keytext.h"
+ 
