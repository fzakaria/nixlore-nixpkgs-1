From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vmware-guest: comment on kernel options
Date: Mon, 16 Dec 2024 21:23:08 +0000
Message-ID: <365698.patch.ddf51624ffbf@nixpkgs.nixlore.dev>
In-Reply-To: <365698@nixpkgs.nixlore.dev>
References: <365698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365698/commits/ddf51624ffbf438d50eede7ae2c4c02285f72f2f
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vmware-guest.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
index f423a45ba429..517751b1a9d4 100644
--- a/nixos/modules/virtualisation/vmware-guest.nix
+++ b/nixos/modules/virtualisation/vmware-guest.nix
@@ -57,20 +57,35 @@ in
     boot.initrd.availableKernelModules = [ "mptspi" ];
     boot.initrd.kernelModules = optionals pkgs.stdenv.hostPlatform.isx86 [ "vmw_pvscsi" ];
 
+    # See https://wiki.archlinux.org/title/VMware/Install_Arch_Linux_as_a_guest
     system.requiredKernelConfig =
       with config.lib.kernelConfig;
       [
+        # Required to detect hypervisor presence
         (isEnabled "HYPERVISOR_GUEST")
+
+        # Allows high-speed communication between host and guest
         (isEnabled "VMWARE_VMCI")
-        (isEnabled "VMWARE_VMCI_SOCKETS")
+
+        # VMCI transport for virtual sockets on guests
+        (isEnabled "VMWARE_VMCI_VSOCKETS")
+
+        # Virtual Ethernet NIC
         (isEnabled "VMXNET3")
+
+        # VMWare Paravirtual RDMA adapter
         (isEnabled "INFINIBAND_VMWARE_PVRDMA")
       ]
       ++ lib.optionals pkgs.stdenv.hostPlatform.isx86 [
+        # Allows host to claim and reclaim memory from the VM
         (isEnabled "VMWARE_BALLOON")
       ]
       ++ lib.optionals (!cfg.headless) [
+        # Used by drag-and-drop and copy-and-paste
         (isEnabled "FUSE_FS")
+
+        # DRM Driver
+        (isEnabled "VMWGFX")
       ];
 
     environment.systemPackages = [ cfg.package ];
