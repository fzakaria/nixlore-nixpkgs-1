From: "m1dugh" <romain.le-miere@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msi-ec: 0-unstable-2024-09-19 -> 0-unstable-2024-11-04
Date: Mon, 04 Nov 2024 10:53:29 +0000
Message-ID: <353627.patch.dd086ca40200@nixpkgs.nixlore.dev>
In-Reply-To: <353627@nixpkgs.nixlore.dev>
References: <353627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353627/commits/dd086ca402002aa4516640774072ec6ee1ecaa28
X-GitHub-Login: m1dugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/msi-ec/default.nix     | 18 ++++--------
 .../os-specific/linux/msi-ec/patches/Makefile | 27 ------------------
 .../linux/msi-ec/patches/makefile.patch       | 28 +++++++++++++++++++
 3 files changed, 33 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/msi-ec/patches/Makefile
 create mode 100644 pkgs/os-specific/linux/msi-ec/patches/makefile.patch

diff --git a/pkgs/os-specific/linux/msi-ec/default.nix b/pkgs/os-specific/linux/msi-ec/default.nix
index 04f186af0844..2720eb652eb9 100644
--- a/pkgs/os-specific/linux/msi-ec/default.nix
+++ b/pkgs/os-specific/linux/msi-ec/default.nix
@@ -8,26 +8,18 @@
 }:
 stdenv.mkDerivation {
   pname = "msi-ec-kmods";
-  version = "0-unstable-2024-09-19";
+  version = "0-unstable-2024-11-04";
 
   src = fetchFromGitHub {
     owner = "BeardOverflow";
     repo = "msi-ec";
-    rev = "94c2a45c04a07096e10d7cb1240e1a201a025dc0";
-    hash = "sha256-amJUoIf5Sl62BLyHLeam2fzN1s+APoWh2dH5QVfJhCs=";
+    rev = "be6f7156cd15f6ecf9d48dfcc30cbd1f693916b8";
+    hash = "sha256-gImiP4OaBt80n+qgVnbhd0aS/zW+05o3DzGCw0jq+0g=";
   };
 
   dontMakeSourcesWritable = false;
 
-  postPatch =
-    let
-      targets = builtins.filter (v: v != "") [
-        (lib.strings.optionalString (kernel.kernelOlder "6.2") "older-kernel-patch")
-        (lib.strings.optionalString (kernel.kernelAtLeast "6.11") "6.11-kernel-patch")
-      ];
-      commands = builtins.map (target: "make ${target}") targets;
-    in
-    lib.concatStringsSep "\n" ([ "cp ${./patches/Makefile} ./Makefile" ] ++ commands);
+  patches = [ ./patches/makefile.patch ];
 
   hardeningDisable = [ "pic" ];
 
@@ -48,6 +40,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.m1dugh ];
     platforms = lib.platforms.linux;
-    broken = kernel.kernelOlder "6.2";
+    broken = kernel.kernelOlder "5.5";
   };
 }
diff --git a/pkgs/os-specific/linux/msi-ec/patches/Makefile b/pkgs/os-specific/linux/msi-ec/patches/Makefile
deleted file mode 100644
index f88fa4022082..000000000000
--- a/pkgs/os-specific/linux/msi-ec/patches/Makefile
+++ /dev/null
@@ -1,27 +0,0 @@
-# Out of the box, the build with this Makefile only works in FHS environments,
-# such as on Ubuntu or Debian. On NixOS, you either need to open an FHS
-# environment using a Nix shell or build this from a specially crafted Nix
-# derivation.
-#
-# This file follows the conventions written down here:
-# https://docs.kernel.org/kbuild/modules.html
-# Make it possible to override the kernel src tree location from Nix derivation.
-KERNEL ?= $(shell uname -r)
-KERNELDIR ?= /lib/modules/$(KERNEL)/build/
-ccflags-y := -std=gnu11 -Wno-declaration-after-statement
-.PHONY: default
-default: modules
-# -m: Build as module.
-obj-m = msi-ec.o
-.PHONY: modules
-modules:
-	@#"M=": Module source. Special variable of the kernel's main Makefile.
-	$(MAKE) -C $(KERNELDIR) M=$(PWD) modules
-.PHONY: modules_install
-modules_install:
-	$(MAKE) -C $(KERNELDIR) M=$(PWD) modules_install
-6.11-kernel-patch:
-	git apply 6.11-kernel.patch
-
-older-kernel-patch:
-	git apply older-kernel.patch
diff --git a/pkgs/os-specific/linux/msi-ec/patches/makefile.patch b/pkgs/os-specific/linux/msi-ec/patches/makefile.patch
new file mode 100644
index 000000000000..0ed29887b3d4
--- /dev/null
+++ b/pkgs/os-specific/linux/msi-ec/patches/makefile.patch
@@ -0,0 +1,28 @@
+diff --git a/Makefile b/Makefile
+index bffcbd4..fd1d8a3 100644
+--- a/Makefile
++++ b/Makefile
+@@ -1,6 +1,7 @@
+ VERSION         := 0.08
+ DKMS_ROOT_PATH  := /usr/src/msi_ec-$(VERSION)
+ TARGET ?= $(shell uname -r)
++KERNELDIR ?= /lib/modules/$(TARGET)/build/
+ 
+ ccflags-y := -std=gnu11 -Wno-declaration-after-statement
+ 
+@@ -10,11 +11,14 @@ obj-m += msi-ec.o
+ all: modules
+ 
+ modules:
+-	@$(MAKE) -C /lib/modules/$(TARGET)/build M=$(CURDIR) modules
++	@$(MAKE) -C $(KERNELDIR) M=$(CURDIR) modules
+ 
+ clean:
+ 	@$(MAKE) -C /lib/modules/$(TARGET)/build M=$(CURDIR) clean
+ 
++modules_install:
++	@$(MAKE) -C $(KERNELDIR) M=$(CURDIR) modules_install
++
+ load:
+ 	insmod msi-ec.ko
+ 
