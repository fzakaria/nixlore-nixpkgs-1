From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] pkgs/test/simple: remove unused builder.sh
Date: Fri, 15 Nov 2024 19:12:08 +0000
Message-ID: <356254.patch.ec3a49b987d0@nixpkgs.nixlore.dev>
In-Reply-To: <356254@nixpkgs.nixlore.dev>
References: <356254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356254/commits/ec3a49b987d08a1a39bdaab42d6b68f81c2f43bb
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oversight in a133a74c8905c58721a2ae129c02c264bf6b3b09.
---
 pkgs/test/simple/builder.sh | 43 -------------------------------------
 1 file changed, 43 deletions(-)
 delete mode 100644 pkgs/test/simple/builder.sh

diff --git a/pkgs/test/simple/builder.sh b/pkgs/test/simple/builder.sh
deleted file mode 100644
index 0b09a109bead..000000000000
--- a/pkgs/test/simple/builder.sh
+++ /dev/null
@@ -1,43 +0,0 @@
-if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; elif [ -f .attrs.sh ]; then . .attrs.sh; fi
-set -x
-
-export NIX_DEBUG=1
-
-source $stdenv/setup
-
-export NIX_ENFORCE_PURITY=1
-
-mkdir $out
-mkdir $out/bin
-
-cat > hello.c <<EOF
-#include <stdio.h>
-
-int main(int argc, char * * argv)
-{
-    printf("Hello World!\n");
-    return 0;
-}
-EOF
-
-#gcc -I/nix/store/foo -I /nix/store/foo -I/usr/lib -I /usr/lib hello.c -o $out/bin/hello
-gcc -I`pwd` -L /nix/store/abcd/lib -isystem /usr/lib hello.c -o $out/bin/hello
-
-$out/bin/hello
-
-cat > hello2.cc <<EOF
-#include <iostream>
-
-int main(int argc, char * * argv)
-{
-    std::cout << "Hello World!\n";
-    std::cout << VALUE << std::endl;
-    return 0;
-}
-EOF
-
-g++ hello2.cc -o $out/bin/hello2 -DVALUE="1 + 2 * 3"
-
-$out/bin/hello2
-
-ld -v
