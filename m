From: "Matei Dibu" <contact@mateidibu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtw8852cu: init at unstable-2024-04-28
Date: Sun, 08 Sep 2024 10:25:30 +0000
Message-ID: <340485.patch.5c5d2f4d33d3@nixpkgs.nixlore.dev>
In-Reply-To: <340485@nixpkgs.nixlore.dev>
References: <340485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340485/commits/5c5d2f4d33d308a4ef2d320439c4d4fc065fd635
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-add-platforms_ops-to-arm_rk-HCI_USB.patch | 22 ++++++
 pkgs/os-specific/linux/rtw8852cu/default.nix  | 78 +++++++++++++++++++
 .../os-specific/linux/rtw8852cu/txe70uh.patch | 14 ++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 4 files changed, 116 insertions(+)
 create mode 100644 pkgs/os-specific/linux/rtw8852cu/0001-add-platforms_ops-to-arm_rk-HCI_USB.patch
 create mode 100644 pkgs/os-specific/linux/rtw8852cu/default.nix
 create mode 100644 pkgs/os-specific/linux/rtw8852cu/txe70uh.patch

diff --git a/pkgs/os-specific/linux/rtw8852cu/0001-add-platforms_ops-to-arm_rk-HCI_USB.patch b/pkgs/os-specific/linux/rtw8852cu/0001-add-platforms_ops-to-arm_rk-HCI_USB.patch
new file mode 100644
index 000000000000..3add7ef71fb5
--- /dev/null
+++ b/pkgs/os-specific/linux/rtw8852cu/0001-add-platforms_ops-to-arm_rk-HCI_USB.patch
@@ -0,0 +1,22 @@
+From bfa5132f52526e8e63a8a88b9c91b47e98374838 Mon Sep 17 00:00:00 2001
+From: Matei Dibu <contact@mateidibu.dev>
+Date: Sun, 15 Sep 2024 17:08:42 +0300
+Subject: [PATCH] add platforms_ops to arm_rk HCI_USB
+
+---
+ platform/arm_rk.mk | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/platform/arm_rk.mk b/platform/arm_rk.mk
+index a7a4f94..8db140e 100644
+--- a/platform/arm_rk.mk
++++ b/platform/arm_rk.mk
+@@ -33,4 +33,5 @@ endif
+ ifeq ($(CONFIG_SDIO_HCI), y)
+ _PLATFORM_FILES = platform/platform_ARM_RK_sdio.c
+ endif
++_PLATFORM_FILES = platform/platform_ops.o
+ endif
+-- 
+2.46.0
+
diff --git a/pkgs/os-specific/linux/rtw8852cu/default.nix b/pkgs/os-specific/linux/rtw8852cu/default.nix
new file mode 100644
index 000000000000..608301b0a56f
--- /dev/null
+++ b/pkgs/os-specific/linux/rtw8852cu/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+  bc,
+  nukeReferences,
+}:
+stdenv.mkDerivation rec {
+  pname = "rtw8852cu";
+  version = "${kernel.version}-unstable-2024-04-28";
+
+  src = fetchFromGitHub {
+    owner = "lwfinger";
+    repo = pname;
+    rev = "d256c2ae282b70f03629e36900da54905ab4187c";
+    hash = "sha256-RHKoy/XMANF7Ma7ZxLhzpTJR3NEQUSQBH/hOLwnvvNg=";
+  };
+
+  nativeBuildInputs = [
+    bc
+    nukeReferences
+  ] ++ kernel.moduleBuildDependencies;
+
+  hardeningDisable = [
+    "pic"
+    "format"
+  ];
+
+  patches = [
+    ./txe70uh.patch
+    ./0001-add-platforms_ops-to-arm_rk-HCI_USB.patch
+  ];
+
+  KVER = kernel.version;
+
+  postPatch = ''
+    substituteInPlace ./Makefile \
+      --replace-fail /sbin/depmod \# \
+      --replace-fail '$(MODDESTDIR)' "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
+
+    substituteInPlace ./platform/i386_pc.mk \
+      --replace-fail /lib/modules "${kernel.dev}/lib/modules"
+
+    substituteInPlace ./platform/arm_rk.mk --replace-fail \
+      /home/android_sdk/Rockchip/Rk3188/kernel "${kernel.dev}/lib/modules/''${KVER}/build" \
+      --replace-fail \
+      /home/android_sdk/Rockchip/Rk3188/prebuilts/gcc/linux-x86/arm/arm-eabi-4.6/bin/arm-eabi- ""
+  '';
+
+  makeFlags =
+    [
+      "ARCH=${stdenv.hostPlatform.linuxArch}"
+      ("CONFIG_PLATFORM_I386_PC=" + (if stdenv.hostPlatform.isx86 then "y" else "n"))
+      ("CONFIG_PLATFORM_ARM_ROCKCHIP=" + (if stdenv.hostPlatform.isAarch then "y" else "n"))
+    ]
+    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+      "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+    ];
+
+  preInstall = ''
+    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
+  '';
+
+  postInstall = ''
+    nuke-refs $out/lib/modules/*/kernel/net/wireless/*.ko
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Driver for Realtek rtl8852cu and rtl8832cu chipsets, provides the 8852cu mod";
+    homepage = "https://github.com/lwfinger/rtl8852cu";
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ matdibu ];
+  };
+}
diff --git a/pkgs/os-specific/linux/rtw8852cu/txe70uh.patch b/pkgs/os-specific/linux/rtw8852cu/txe70uh.patch
new file mode 100644
index 000000000000..58b0ba3f8a41
--- /dev/null
+++ b/pkgs/os-specific/linux/rtw8852cu/txe70uh.patch
@@ -0,0 +1,14 @@
+diff --git a/os_dep/linux/usb_intf.c b/os_dep/linux/usb_intf.c
+index 760030b..64298f1 100755
+--- a/os_dep/linux/usb_intf.c
++++ b/os_dep/linux/usb_intf.c
+@@ -145,7 +145,9 @@ static struct usb_device_id rtw_usb_id_tbl[] = {
+ 	{USB_DEVICE_AND_INTERFACE_INFO(USB_VENDER_ID_REALTEK, 0xC85A, 0xff, 0xff, 0xff), .driver_info = RTL8852C},
+ 	{USB_DEVICE_AND_INTERFACE_INFO(USB_VENDER_ID_REALTEK, 0xC832, 0xff, 0xff, 0xff), .driver_info = RTL8852C},
+ 	{USB_DEVICE_AND_INTERFACE_INFO(USB_VENDER_ID_REALTEK, 0xC85D, 0xff, 0xff, 0xff), .driver_info = RTL8852C},
+-	{USB_DEVICE_AND_INTERFACE_INFO(0x35b2, 0x0502, 0xff, 0xff, 0xff), .driver_info = RTL8852C}, /* TP-Link AXE5400 */
++	{USB_DEVICE_AND_INTERFACE_INFO(0x35b2, 0x0502, 0xff, 0xff, 0xff), .driver_info = RTL8852C}, /* TP-Link AXE5400 (RTW8832CU) */
++	{USB_DEVICE_AND_INTERFACE_INFO(0x35bc, 0x0101, 0xff, 0xff, 0xff), .driver_info = RTL8852C}, /* TP-Link AXE5400 TX50UH (RTW8832CU) */
++	{USB_DEVICE_AND_INTERFACE_INFO(0x35bc, 0x0102, 0xff, 0xff, 0xff), .driver_info = RTL8852C}, /* TP-Link AXE5400 TXE70UH (RTW8852CU) */
+ 	{}	/* Terminating entry */
+ };
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 3e910943790e..def3aceabfc3 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -474,6 +474,8 @@ in {
 
     rtw88 = callPackage ../os-specific/linux/rtw88 { };
 
+    rtw8852cu = callPackage ../os-specific/linux/rtw8852cu { };
+
     rtw89 = if lib.versionOlder kernel.version "5.16" then callPackage ../os-specific/linux/rtw89 { } else null;
 
     openafs_1_8 = callPackage ../servers/openafs/1.8/module.nix { };
