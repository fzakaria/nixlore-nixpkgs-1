From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pdisk: Fix build
Date: Sun, 09 Mar 2025 17:42:14 +0000
Message-ID: <388480.patch.173ec7d67a70@nixpkgs.nixlore.dev>
In-Reply-To: <388480@nixpkgs.nixlore.dev>
References: <388480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388480/commits/173ec7d67a703749c68e1f340bf8cbdfd71e9a55
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdisk/cmdline.patch | 13 +++++++++++++
 pkgs/by-name/pd/pdisk/package.nix   |  3 +++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdisk/cmdline.patch

diff --git a/pkgs/by-name/pd/pdisk/cmdline.patch b/pkgs/by-name/pd/pdisk/cmdline.patch
new file mode 100644
index 000000000000..42642dbcf676
--- /dev/null
+++ b/pkgs/by-name/pd/pdisk/cmdline.patch
@@ -0,0 +1,13 @@
+--- a/cmdline.c	2021-10-05 22:29:41.000000000 -0700
++++ a/cmdline.c	2024-05-30 12:05:29.146787602 -0700
+@@ -22,10 +22,8 @@
+  * @APPLE_LICENSE_HEADER_END@
+  */
+ #include <stdio.h>
+-#ifndef __linux__
+ #include <stdlib.h>
+ #include <unistd.h>
+-#endif
+ #include <string.h>
+ #include <errno.h>
+ #include <fcntl.h>
diff --git a/pkgs/by-name/pd/pdisk/package.nix b/pkgs/by-name/pd/pdisk/package.nix
index faf97b83f5d0..418d08309e0c 100644
--- a/pkgs/by-name/pd/pdisk/package.nix
+++ b/pkgs/by-name/pd/pdisk/package.nix
@@ -39,6 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://aur.archlinux.org/cgit/aur.git/plain/linux_strerror.patch?h=pdisk&id=d0c930ea8bcac008bbd0ade1811133a625caea54";
       sha256 = "sha256-HGJIS+vTn6456KtaETutIgTPPBm2C9OHf1anG8yaJPo=";
     })
+
+    # Fix missing includes on Linux
+    ./cmdline.patch
   ];
 
   postPatch =
