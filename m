From: "Felix Singer" <felix.singer@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualbox-guest-modules-mainline: init
Date: Tue, 01 Jul 2025 19:57:08 +0000
Message-ID: <421602.patch.50f9941d9489@nixpkgs.nixlore.dev>
In-Reply-To: <421602@nixpkgs.nixlore.dev>
References: <421602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421602/commits/50f9941d9489b79b0e893fd5b0db926a6552c0f2
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Virtualbox guest modules in mainline Linux have the same names as
the 3rd party ones and thus they conflict. So create a dedicated package
for the mainline modules.

Signed-off-by: Felix Singer <felix.singer@secunet.com>
---
 .../default.nix                               | 37 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/os-specific/linux/virtualbox-guest-modules-mainline/default.nix

diff --git a/pkgs/os-specific/linux/virtualbox-guest-modules-mainline/default.nix b/pkgs/os-specific/linux/virtualbox-guest-modules-mainline/default.nix
new file mode 100644
index 000000000000..a8992ef59627
--- /dev/null
+++ b/pkgs/os-specific/linux/virtualbox-guest-modules-mainline/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  kernel,
+  kernelModuleMakeFlags,
+}:
+
+stdenv.mkDerivation {
+  pname = "virtualbox-guest-modules-mainline";
+  inherit (kernel) src version postPatch nativeBuildInputs;
+
+  kernel_dev = kernel.dev;
+  kernelVersion = kernel.modDirVersion;
+
+  modulePath = "drivers/virt/vboxguest";
+
+  buildPhase = ''
+    BUILT_KERNEL=$kernel_dev/lib/modules/$kernelVersion/build
+
+    cp $BUILT_KERNEL/Module.symvers .
+    cp $BUILT_KERNEL/.config .
+    cp $kernel_dev/vmlinux .
+
+    sed -i '/# CONFIG_VBOXGUEST is not set/c\CONFIG_VBOXGUEST=m' .config
+
+    make "-j$NIX_BUILD_CORES" modules_prepare
+    make "-j$NIX_BUILD_CORES" M=$modulePath modules
+  '';
+
+  installPhase = ''
+    make \
+      INSTALL_MOD_PATH="$out" \
+      XZ="xz -T$NIX_BUILD_CORES" \
+      M="$modulePath" \
+      modules_install
+  '';
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 9bd2dfa75fd1..c38718315266 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -657,6 +657,8 @@ in
 
         vmware = callPackage ../os-specific/linux/vmware { };
 
+        virtualbox-guest-modules-mainline = callPackage ../os-specific/linux/virtualbox-guest-modules-mainline { };
+
         wireguard =
           if lib.versionOlder kernel.version "5.6" then
             callPackage ../os-specific/linux/wireguard { }
