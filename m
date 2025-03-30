From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] untie: fix build with gcc14
Date: Sun, 30 Mar 2025 12:39:50 +0000
Message-ID: <394593.patch.b0f202003e6e@nixpkgs.nixlore.dev>
In-Reply-To: <394593@nixpkgs.nixlore.dev>
References: <394593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394593/commits/b0f202003e6e95d842ae071700edef96c0bfb40c
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patch that adds `#define _GNU_SOURCE` to `untie.c`, as glibc
wrapper over clone syscall is not declared otherwise.
Fixes `-Wimplicit-function-declaration` error:
```
untie.c:411:15: error: implicit declaration of function 'clone';
did you mean 'close'? []
  411 |         ret = clone(child_process, &stack[STACK_SIZE - 1], flags, &args_info);
      |               ^~~~~
      |               close
make: *** [<builtin>: untie.o] Error 1
```
---
 pkgs/by-name/un/untie/add-define-gnu-source.patch | 12 ++++++++++++
 pkgs/by-name/un/untie/package.nix                 |  5 +++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/un/untie/add-define-gnu-source.patch

diff --git a/pkgs/by-name/un/untie/add-define-gnu-source.patch b/pkgs/by-name/un/untie/add-define-gnu-source.patch
new file mode 100644
index 000000000000..aaaf99149e31
--- /dev/null
+++ b/pkgs/by-name/un/untie/add-define-gnu-source.patch
@@ -0,0 +1,12 @@
+diff --git a/untie.c b/untie.c
+index f08a10d..d3d20b4 100644
+--- a/untie.c
++++ b/untie.c
+@@ -18,6 +18,7 @@
+  * Copyright (c) 2006, 2007 Guillaume Chazarain <guichaz@yahoo.fr>
+  */
+ 
++#define _GNU_SOURCE
+ #include <sys/time.h>
+ #include <sys/resource.h>
+ #include <sys/wait.h>
diff --git a/pkgs/by-name/un/untie/package.nix b/pkgs/by-name/un/untie/package.nix
index 9dee6d7e422d..2bb38695f509 100644
--- a/pkgs/by-name/un/untie/package.nix
+++ b/pkgs/by-name/un/untie/package.nix
@@ -12,6 +12,11 @@ stdenv.mkDerivation rec {
     sha256 = "1334ngvbi4arcch462mzi5vxvxck4sy1nf0m58116d9xmx83ak0m";
   };
 
+  patches = [
+    # fix build with gcc14
+    ./add-define-gnu-source.patch
+  ];
+
   makeFlags = [ "PREFIX=$(out)" ];
 
   meta = with lib; {
