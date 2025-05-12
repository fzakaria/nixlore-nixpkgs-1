From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecopcr: fix build
Date: Mon, 12 May 2025 12:59:45 +0000
Message-ID: <406441.patch.f8d286480dd7@nixpkgs.nixlore.dev>
In-Reply-To: <406441@nixpkgs.nixlore.dev>
References: <406441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406441/commits/f8d286480dd775dedd72bb2416643591fa88c3a0
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply patch to make compilation work on GCC 14
---
 pkgs/by-name/ec/ecopcr/gcc14.patch | 12 ++++++++++++
 pkgs/by-name/ec/ecopcr/package.nix |  4 ++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/ec/ecopcr/gcc14.patch

diff --git a/pkgs/by-name/ec/ecopcr/gcc14.patch b/pkgs/by-name/ec/ecopcr/gcc14.patch
new file mode 100644
index 000000000000..524e5b7b144d
--- /dev/null
+++ b/pkgs/by-name/ec/ecopcr/gcc14.patch
@@ -0,0 +1,12 @@
+diff --git a/src/ecogrep.c b/src/ecogrep.c
+index 8d45312..d9fe676 100644
+--- a/src/ecogrep.c
++++ b/src/ecogrep.c
+@@ -5,6 +5,7 @@
+ #include <getopt.h>
+ #include <stdlib.h>
+ #include <sys/stat.h>
++#include <unistd.h>
+ 
+ 
+ #define VERSION "0.1"
diff --git a/pkgs/by-name/ec/ecopcr/package.nix b/pkgs/by-name/ec/ecopcr/package.nix
index b49f26826d62..c337244350fa 100644
--- a/pkgs/by-name/ec/ecopcr/package.nix
+++ b/pkgs/by-name/ec/ecopcr/package.nix
@@ -16,6 +16,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-ssvWpi7HuuRRAkpqqrX3ijLuBqM3QsrmrG+t7/m6fZA=";
   };
 
+  patches = [
+    ./gcc14.patch
+  ];
+
   buildInputs = [
     gcc
     python3
