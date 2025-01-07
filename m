From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/image.modules: siplify type for better UX
Date: Tue, 07 Jan 2025 06:03:03 +0000
Message-ID: <371696.patch.6e6be766010b@nixpkgs.nixlore.dev>
In-Reply-To: <371696@nixpkgs.nixlore.dev>
References: <371696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371696/commits/6e6be766010b911c69ac096735199f13344b1df1
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usage before:

```
image.modules.my-format = [
  (
    { config, pkgs, ... }:
    {
      imports = [ ./my-other-module.nix ];
      foo = "bar";
    };
  )
]
```

Usage after:

```
image.modules.my-format = { config, pkgs, ... }: {
  imports = [ ./my-other-module.nix ];
  foo = "bar";
};
```

If the user wants to pass a list of modules only:
```
image.modules.my-format.imports = [
  ./module1.nix
  ./module2.nix
]
```

cc @phaer @zimbatm
---
 nixos/modules/image/images.nix | 89 ++++++++++++++++------------------
 1 file changed, 41 insertions(+), 48 deletions(-)

diff --git a/nixos/modules/image/images.nix b/nixos/modules/image/images.nix
index 84e364818adc..6040a5c76182 100644
--- a/nixos/modules/image/images.nix
+++ b/nixos/modules/image/images.nix
@@ -9,59 +9,52 @@ let
   inherit (lib) types;
 
   imageModules = {
-    amazon = [ ../../maintainers/scripts/ec2/amazon-image.nix ];
-    azure = [ ../virtualisation/azure-image.nix ];
-    digital-ocean = [ ../virtualisation/digital-ocean-image.nix ];
-    google-compute = [ ../virtualisation/google-compute-image.nix ];
-    hyperv = [ ../virtualisation/hyperv-image.nix ];
-    linode = [ ../virtualisation/linode-image.nix ];
-    lxc = [ ../virtualisation/lxc-container.nix ];
-    lxc-metadata = [ ../virtualisation/lxc-image-metadata.nix ];
-    oci = [ ../virtualisation/oci-image.nix ];
-    openstack = [ ../../maintainers/scripts/openstack/openstack-image.nix ];
-    openstack-zfs = [ ../../maintainers/scripts/openstack/openstack-image-zfs.nix ];
-    proxmox = [ ../virtualisation/proxmox-image.nix ];
-    proxmox-lxc = [ ../virtualisation/proxmox-lxc.nix ];
-    qemu-efi = [ ../virtualisation/disk-image.nix ];
-    qemu = [
-      ../virtualisation/disk-image.nix
-      {
-        image.efiSupport = false;
-      }
-    ];
-    raw-efi = [
-      ../virtualisation/disk-image.nix
-      {
-        image.format = "raw";
-      }
-    ];
-    raw = [
-      ../virtualisation/disk-image.nix
-      {
-        image.format = "raw";
-        image.efiSupport = false;
-      }
-    ];
-    kubevirt = [ ../virtualisation/kubevirt.nix ];
-    vagrant-virtualbox = [ ../virtualisation/vagrant-virtualbox-image.nix ];
-    virtualbox = [ ../virtualisation/virtualbox-image.nix ];
-    vmware = [ ../virtualisation/vmware-image.nix ];
-    iso = [ ../installer/cd-dvd/iso-image.nix ];
-    iso-installer = [ ../installer/cd-dvd/installation-cd-base.nix ];
-    sd-card = [
-      (
+    amazon = ../../maintainers/scripts/ec2/amazon-image.nix;
+    azure = ../virtualisation/azure-image.nix;
+    digital-ocean = ../virtualisation/digital-ocean-image.nix;
+    google-compute = ../virtualisation/google-compute-image.nix;
+    hyperv = ../virtualisation/hyperv-image.nix;
+    linode = ../virtualisation/linode-image.nix;
+    lxc = ../virtualisation/lxc-container.nix;
+    lxc-metadata = ../virtualisation/lxc-image-metadata.nix;
+    oci = ../virtualisation/oci-image.nix;
+    openstack = ../../maintainers/scripts/openstack/openstack-image.nix;
+    openstack-zfs = ../../maintainers/scripts/openstack/openstack-image-zfs.nix;
+    proxmox = ../virtualisation/proxmox-image.nix;
+    proxmox-lxc = ../virtualisation/proxmox-lxc.nix;
+    qemu-efi = ../virtualisation/disk-image.nix;
+    qemu = {
+      imports = [ ../virtualisation/disk-image.nix ];
+      image.efiSupport = false;
+    };
+    raw-efi = {
+      imports = [ ../virtualisation/disk-image.nix ];
+      image.format = "raw";
+    };
+    raw = {
+      imports = [ ../virtualisation/disk-image.nix ];
+      image.format = "raw";
+      image.efiSupport = false;
+    };
+    kubevirt = ../virtualisation/kubevirt.nix;
+    vagrant-virtualbox = ../virtualisation/vagrant-virtualbox-image.nix;
+    virtualbox = ../virtualisation/virtualbox-image.nix;
+    vmware = ../virtualisation/vmware-image.nix;
+    iso = ../installer/cd-dvd/iso-image.nix;
+    iso-installer = ../installer/cd-dvd/installation-cd-base.nix;
+    sd-card = {
+      imports =
         let
           module = ../. + "/installer/sd-card/sd-image-${pkgs.targetPlatform.linuxArch}.nix";
         in
-        if builtins.pathExists module then module else throw "The module ${module} does not exist."
-      )
-    ];
-    kexec = [ ../installer/netboot/netboot-minimal.nix ];
+        if builtins.pathExists module then [ module ] else throw "The module ${module} does not exist.";
+    };
+    kexec = ../installer/netboot/netboot-minimal.nix;
   };
   imageConfigs = lib.mapAttrs (
-    name: modules:
+    name: module:
     extendModules {
-      inherit modules;
+      modules = [ module ];
     }
   ) config.image.modules;
 in
@@ -77,7 +70,7 @@ in
       };
     };
     image.modules = lib.mkOption {
-      type = types.attrsOf (types.listOf types.deferredModule);
+      type = types.attrsOf types.deferredModule;
       description = ''
         image-specific NixOS Modules used for `system.build.images`.
       '';
