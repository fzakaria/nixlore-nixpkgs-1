From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vmware-guest: Add required kernel config
Date: Mon, 16 Dec 2024 21:23:07 +0000
Message-ID: <365698.patch.4f0a9b90934e@nixpkgs.nixlore.dev>
In-Reply-To: <365698@nixpkgs.nixlore.dev>
References: <365698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365698/commits/4f0a9b90934e78fce54b96d5609c590053449b50
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vmware-guest.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
index 5b9f309f153a..f423a45ba429 100644
--- a/nixos/modules/virtualisation/vmware-guest.nix
+++ b/nixos/modules/virtualisation/vmware-guest.nix
@@ -57,6 +57,22 @@ in
     boot.initrd.availableKernelModules = [ "mptspi" ];
     boot.initrd.kernelModules = optionals pkgs.stdenv.hostPlatform.isx86 [ "vmw_pvscsi" ];
 
+    system.requiredKernelConfig =
+      with config.lib.kernelConfig;
+      [
+        (isEnabled "HYPERVISOR_GUEST")
+        (isEnabled "VMWARE_VMCI")
+        (isEnabled "VMWARE_VMCI_SOCKETS")
+        (isEnabled "VMXNET3")
+        (isEnabled "INFINIBAND_VMWARE_PVRDMA")
+      ]
+      ++ lib.optionals pkgs.stdenv.hostPlatform.isx86 [
+        (isEnabled "VMWARE_BALLOON")
+      ]
+      ++ lib.optionals (!cfg.headless) [
+        (isEnabled "FUSE_FS")
+      ];
+
     environment.systemPackages = [ cfg.package ];
 
     systemd.services.vmware = {
