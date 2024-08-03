From: "Casey Stark" <stark@caseystark.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Cherrypick looking glass patch for linux 6.10
Date: Sat, 03 Aug 2024 13:57:59 +0000
Message-ID: <331991.patch.fa3d727362ff@nixpkgs.nixlore.dev>
In-Reply-To: <331991@nixpkgs.nixlore.dev>
References: <331991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331991/commits/fa3d727362ff2eaeddbfcd10c89782d1b39cd90f
X-GitHub-Login: starkca90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-module-fix-build-on-linux-6.10.patch | 37 +++++++++++++++++++
 pkgs/os-specific/linux/kvmfr/default.nix      |  5 ++-
 2 files changed, 41 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/kvmfr/0001-module-fix-build-on-linux-6.10.patch

diff --git a/pkgs/os-specific/linux/kvmfr/0001-module-fix-build-on-linux-6.10.patch b/pkgs/os-specific/linux/kvmfr/0001-module-fix-build-on-linux-6.10.patch
new file mode 100644
index 000000000000..7c949f0971a8
--- /dev/null
+++ b/pkgs/os-specific/linux/kvmfr/0001-module-fix-build-on-linux-6.10.patch
@@ -0,0 +1,37 @@
+From 7305ce36af211220419eeab302ff28793d515df2 Mon Sep 17 00:00:00 2001
+From: Geoffrey McRae <geoff@hostfission.com>
+Date: Fri, 7 Jun 2024 19:01:38 +1000
+Subject: [PATCH] [module] fix build on linux 6.10
+
+Fixes #1124 - Thanks @pongo1231
+---
+ module/dkms.conf | 2 +-
+ module/kvmfr.c   | 1 +
+ 2 files changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/module/dkms.conf b/module/dkms.conf
+index 9d2a02c0..486a61ed 100644
+--- a/module/dkms.conf
++++ b/module/dkms.conf
+@@ -1,5 +1,5 @@
+ PACKAGE_NAME="kvmfr"
+-PACKAGE_VERSION="0.0.9"
++PACKAGE_VERSION="0.0.10"
+ BUILT_MODULE_NAME[0]="${PACKAGE_NAME}"
+ MAKE[0]="make KDIR=${kernel_source_dir}"
+ CLEAN="make KDIR=${kernel_source_dir} clean"
+diff --git a/module/kvmfr.c b/module/kvmfr.c
+index b5acd18d..c99a5d79 100644
+--- a/module/kvmfr.c
++++ b/module/kvmfr.c
+@@ -30,6 +30,7 @@
+ #include <linux/highmem.h>
+ #include <linux/memremap.h>
+ #include <linux/version.h>
++#include <linux/vmalloc.h>
+ 
+ #include <asm/io.h>
+ 
+-- 
+2.45.2
+
diff --git a/pkgs/os-specific/linux/kvmfr/default.nix b/pkgs/os-specific/linux/kvmfr/default.nix
index 3224fc137db1..21255e1a9214 100644
--- a/pkgs/os-specific/linux/kvmfr/default.nix
+++ b/pkgs/os-specific/linux/kvmfr/default.nix
@@ -6,6 +6,9 @@ stdenv.mkDerivation {
 
   src = looking-glass-client.src;
   sourceRoot = "${looking-glass-client.src.name}/module";
+  patches = lib.optional (kernel.kernelAtLeast "6.10") [
+    ./0001-module-fix-build-on-linux-6.10.patch
+  ];
   hardeningDisable = [ "pic" "format" ];
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
@@ -26,7 +29,7 @@ stdenv.mkDerivation {
     '';
     homepage = "https://github.com/gnif/LookingGlass";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ j-brn ];
+    maintainers = with maintainers; [ j-brn starkca90 ];
     platforms = [ "x86_64-linux" ];
     broken = kernel.kernelOlder "5.3";
   };
