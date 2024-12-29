From: "Deadbeef" <ent3rm4n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cnijfilter2: add patch to fix missing import
Date: Sun, 29 Dec 2024 11:44:37 +0000
Message-ID: <369086.patch.913c5d2636eb@nixpkgs.nixlore.dev>
In-Reply-To: <369086@nixpkgs.nixlore.dev>
References: <369086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369086/commits/913c5d2636eb4865e48ddad749c1b4b77a7b96dc
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cn/cnijfilter2/package.nix              |  1 +
 .../cn/cnijfilter2/patches/add_missing_import.patch  | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/cn/cnijfilter2/patches/add_missing_import.patch

diff --git a/pkgs/by-name/cn/cnijfilter2/package.nix b/pkgs/by-name/cn/cnijfilter2/package.nix
index c040987773cd..b3a2e4f8afa6 100644
--- a/pkgs/by-name/cn/cnijfilter2/package.nix
+++ b/pkgs/by-name/cn/cnijfilter2/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation {
 
   patches = [
     ./patches/get_protocol.patch
+    ./patches/add_missing_import.patch
   ];
 
   # lgmon3's --enable-libdir flag is used soley for specifying in which
diff --git a/pkgs/by-name/cn/cnijfilter2/patches/add_missing_import.patch b/pkgs/by-name/cn/cnijfilter2/patches/add_missing_import.patch
new file mode 100644
index 000000000000..298416e27706
--- /dev/null
+++ b/pkgs/by-name/cn/cnijfilter2/patches/add_missing_import.patch
@@ -0,0 +1,12 @@
+diff --git a/lgmon3/src/keytext.c b/lgmon3/src/keytext.c
+index 8c15ff8..b80bbe5 100644
+--- a/lgmon3/src/keytext.c
++++ b/lgmon3/src/keytext.c
+@@ -37,6 +37,7 @@
+ #include <unistd.h>
+ #include <libxml/parser.h>	/* Ver.2.80 */
+ #include <string.h>
++#include <stdlib.h>
+ 
+ #include "keytext.h"
+ 
