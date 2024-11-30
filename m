From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ldmud: patch mysql configure script detection
Date: Sat, 30 Nov 2024 00:12:20 +0000
Message-ID: <360262.patch.04704adcd6de@nixpkgs.nixlore.dev>
In-Reply-To: <360262@nixpkgs.nixlore.dev>
References: <360262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360262/commits/04704adcd6dea22bec5a9583186ca56f78923738
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream `configure.ac`'s `AC_LANG_PROGRAM` for mysql feature
detection seems to be incompatible with the `mariadb-connector-c`
package, resulting in support not being detected.

Digging in to the `config.log` we can see it's a type mismatch error
from the test program `.c`:

```
configure:11661: checking for mySQL
configure:11694: gcc -c -g -O2 -fwrapv -I/usr/inet6/include -I/nix/store/ya8wpj6dqz39024v6xrv504i9kyidpil-mariadb-connector-c-3.1.21-dev/include/mysql conftest.c >&5
conftest.c: In function 'foo':
conftest.c:90:12: error: returning 'MYSQL *' {aka 'struct st_mysql *'} from a function with incompatible return type 'struct MYSQL *' [-Wincompatible-pointer-types]
90 |     return &var;
|            ^~~~
```

This commit resolves the issue locally by applying a small patch.
---
 pkgs/games/ldmud/default.nix        |  2 +-
 pkgs/games/ldmud/mysql-compat.patch | 13 +++++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/games/ldmud/mysql-compat.patch

diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
index a1c66918a690..5dcd6dfbc80e 100644
--- a/pkgs/games/ldmud/default.nix
+++ b/pkgs/games/ldmud/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-PkrjP7tSZMaj61Hsn++7+CumhqFPLbf0+eAI6afP9HA=";
   };
 
-  patches = [ ./libxml2-2.12.0-compat.patch ];
+  patches = [ ./libxml2-2.12.0-compat.patch ./mysql-compat.patch ];
 
   sourceRoot = "${src.name}/src";
 
diff --git a/pkgs/games/ldmud/mysql-compat.patch b/pkgs/games/ldmud/mysql-compat.patch
new file mode 100644
index 000000000000..36aabfc08cef
--- /dev/null
+++ b/pkgs/games/ldmud/mysql-compat.patch
@@ -0,0 +1,13 @@
+diff --git src/autoconf/configure.ac src/autoconf/configure.ac
+index 156e97f4..6d70bf33 100644
+--- src/autoconf/configure.ac
++++ src/autoconf/configure.ac
+@@ -1410,7 +1410,7 @@ AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[
+ #include <mysql.h>
+ #include <errmsg.h>
+ 
+-struct MYSQL * foo(void)
++struct st_mysql * foo(void)
+ {
+     static MYSQL var;
+     
