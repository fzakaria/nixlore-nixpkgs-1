From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualization: add bool option isVmVariant
Date: Fri, 18 Apr 2025 23:21:59 +0000
Message-ID: <399883.patch.4f514098d8c6@nixpkgs.nixlore.dev>
In-Reply-To: <399883@nixpkgs.nixlore.dev>
References: <399883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399883/commits/4f514098d8c611fec7fa1ad5efdc094b88eeed71
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discourse.nixos.org/t/nixos-configuration-conditional-on-the-vmvariant/38804
---
 nixos/modules/virtualisation/build-vm.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/virtualisation/build-vm.nix b/nixos/modules/virtualisation/build-vm.nix
index 76b9c1b6227a..5012703c47f4 100644
--- a/nixos/modules/virtualisation/build-vm.nix
+++ b/nixos/modules/virtualisation/build-vm.nix
@@ -31,6 +31,17 @@ in
 {
   options = {
 
+    virtualisation.isVmVariant = mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        This option is `true` if the machine configurations was produced by `nixos-rebuild build-vm`.
+        Unlike {option}`virtualisation.vmVariant`, where you can set definitions that are only for the
+        VM, this option can be read from to make definitions conditional in the context being _not_ the VM variant.
+        Example: `lib.mkIf (!config.virtualisation.isVmVariant) { ... }`.
+      '';
+    };
+
     virtualisation.vmVariant = mkOption {
       description = ''
         Machine configuration to be added for the vm script produced by `nixos-rebuild build-vm`.
@@ -68,6 +79,10 @@ in
             _: throw "virtualisation.vmVariant*.virtualisation.vmVariantWithBootloader is not supported";
         };
       };
+      config = {
+        # `lib.mkOverride 0` to match `isSpecialisation` behavior
+        virtualisation.isVmVariant = lib.mkOverride 0 true;
+      };
     };
 
   };
