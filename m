From: "Peter Bex" <peter@more-magic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librem-ec-acpi: init at 0.9.2
Date: Tue, 29 Oct 2024 10:30:18 +0000
Message-ID: <352070.patch.7350882f54f3@nixpkgs.nixlore.dev>
In-Reply-To: <352070@nixpkgs.nixlore.dev>
References: <352070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352070/commits/7350882f54f303bfef48bb18ad6f02ff2df5bc8c
X-GitHub-Login: sjamaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Users of NixOS on the Librem 14 laptop from Purism will want to include
this out-of-tree kernel module in their system configuration

  boot.extraModulePackages = with config.boot.kernelPackages;
    [ librem-ec-acpi ];
---
 .../purism/librem-ec-acpi/Makefile.patch      | 16 ++++++
 .../linux/purism/librem-ec-acpi/default.nix   | 49 +++++++++++++++++++
 .../purism/librem-ec-acpi/linux-6.10.3.patch  | 26 ++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 4 files changed, 93 insertions(+)
 create mode 100644 pkgs/os-specific/linux/purism/librem-ec-acpi/Makefile.patch
 create mode 100644 pkgs/os-specific/linux/purism/librem-ec-acpi/default.nix
 create mode 100644 pkgs/os-specific/linux/purism/librem-ec-acpi/linux-6.10.3.patch

diff --git a/pkgs/os-specific/linux/purism/librem-ec-acpi/Makefile.patch b/pkgs/os-specific/linux/purism/librem-ec-acpi/Makefile.patch
new file mode 100644
index 000000000000..a1b214a65356
--- /dev/null
+++ b/pkgs/os-specific/linux/purism/librem-ec-acpi/Makefile.patch
@@ -0,0 +1,16 @@
+diff --git a/Makefile b/Makefile
+index d8d3f91..47abc37 100644
+--- a/Makefile
++++ b/Makefile
+@@ -1,8 +1,10 @@
+ obj-m := librem_ec_acpi.o
+-KERNEL_DIR = /lib/modules/$(shell uname -r)/build
+ 
+ all:
+ 	$(MAKE) -C "$(KERNEL_DIR)" M="$(PWD)" modules
+ 
++install:
++	$(MAKE) -C "$(KERNEL_DIR)" M="$(PWD)" modules_install
++
+ clean:
+ 	$(MAKE) -C "$(KERNEL_DIR)" M="$(PWD)" clean
diff --git a/pkgs/os-specific/linux/purism/librem-ec-acpi/default.nix b/pkgs/os-specific/linux/purism/librem-ec-acpi/default.nix
new file mode 100644
index 000000000000..d84d41d1dc1a
--- /dev/null
+++ b/pkgs/os-specific/linux/purism/librem-ec-acpi/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  kernel,
+}:
+
+let
+  version = "0.9.2";
+in
+stdenv.mkDerivation {
+  pname = "librem-ec-acpi";
+  version = "${version}-${kernel.version}";
+
+  src = fetchFromGitLab {
+    domain = "source.puri.sm";
+    owner = "nicole.faerber";
+    repo = "librem-ec-acpi-dkms";
+    rev = "v${version}";
+    sha256 = "gPb1/4UPbwjJiqtP27KKjiIKxIYEl2nlQACUAlxVEFU=";
+  };
+
+  hardeningDisable = [ "pic" ];
+
+  KERNEL_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+  INSTALL_MOD_PATH = placeholder "out";
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  installFlags = [ "DEPMOD=true" ];
+  enableParallelBuilding = true;
+
+  patches = [
+    # Required to drop assumption of location of module build directory
+    # and ensure installation of compiled module:
+    ./Makefile.patch
+    # Required to make it work on newer Linux versions, as per
+    # https://source.puri.sm/nicole.faerber/librem-ec-acpi-dkms/-/merge_requests/2
+    ./linux-6.10.3.patch
+  ];
+
+  meta = with lib; {
+    homepage = "https://source.puri.sm/nicole.faerber/librem-ec-acpi-dkms";
+    maintainers = [ maintainers.sjamaan ];
+    license = lib.licenses.gpl2Only;
+    description = "Kernel module for the Purism Librem EC ACPI DKMS";
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/os-specific/linux/purism/librem-ec-acpi/linux-6.10.3.patch b/pkgs/os-specific/linux/purism/librem-ec-acpi/linux-6.10.3.patch
new file mode 100644
index 000000000000..d74c17b9ee68
--- /dev/null
+++ b/pkgs/os-specific/linux/purism/librem-ec-acpi/linux-6.10.3.patch
@@ -0,0 +1,26 @@
+From 13fc2a3949c30cfd8624acdbc97c7942aee588f8 Mon Sep 17 00:00:00 2001
+From: primalmotion <primalmotion@pm.me>
+Date: Tue, 6 Aug 2024 18:14:10 +0200
+Subject: [PATCH] fixed: build on linux 6.10.3
+
+---
+ librem_ec_acpi.c | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/librem_ec_acpi.c b/librem_ec_acpi.c
+index 4e8ebf3..d53f580 100644
+--- a/librem_ec_acpi.c
++++ b/librem_ec_acpi.c
+@@ -779,7 +779,9 @@ static SIMPLE_DEV_PM_OPS(librem_ec_pm, librem_ec_suspend, librem_ec_resume);
+ 
+ static struct acpi_driver librem_ec_driver = {
+ 	.name = "Librem EC ACPI Driver",
++#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 10, 3)
+ 	.owner = THIS_MODULE,
++#endif
+ 	.class = "hotkey",
+ 	.ids = device_ids,
+ 	// .flags = ACPI_DRIVER_ALL_NOTIFY_EVENTS,
+-- 
+GitLab
+
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 266909d4dedf..698e94173ec8 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -617,6 +617,8 @@ in {
 
     tsme-test = callPackage ../os-specific/linux/tsme-test { };
 
+    librem-ec-acpi = callPackage ../os-specific/linux/purism/librem-ec-acpi { };
+
   } // lib.optionalAttrs config.allowAliases {
     ati_drivers_x11 = throw "ati drivers are no longer supported by any kernel >=4.1"; # added 2021-05-18;
     hid-nintendo = throw "hid-nintendo was added in mainline kernel version 5.16"; # Added 2023-07-30
