From: "ErrorNoInternet" <errornointernet@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libvirt: add option to autostart default networks
Date: Tue, 16 Apr 2024 06:43:59 +0000
Message-ID: <304463.patch.f49fe1dc3b57@nixpkgs.nixlore.dev>
In-Reply-To: <304463@nixpkgs.nixlore.dev>
References: <304463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304463/commits/f49fe1dc3b57649f803f38a6bfe7b4b083e79172
X-GitHub-Login: ErrorNoInternet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow users to automatically start the `default` network without
imperatively symlinking in /var/lib/libvirt/qemu/networks or running
`sudo virsh net-start default` on startup.

Related PR: https://github.com/NixOS/nixpkgs/pull/186358
---
 nixos/modules/virtualisation/libvirtd.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 226ece817670..5d82a7a4a84b 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -125,6 +125,14 @@ let
           Packages containing out-of-tree vhost-user drivers.
         '';
       };
+
+      autostartDefaultNetworks = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Automatically start the default libvirtd qemu networks.
+        '';
+      };
     };
   };
 
@@ -390,7 +398,7 @@ in
         # Copy default libvirt network config .xml files to /var/lib
         # Files modified by the user will not be overwritten
         for i in $(cd ${cfg.package}/var/lib && echo \
-            libvirt/qemu/networks/*.xml \
+            libvirt/qemu/networks/*.xml ${optionalString cfg.qemu.autostartDefaultNetworks "libvirt/qemu/networks/autostart/*.xml"} \
             libvirt/nwfilter/*.xml );
         do
             mkdir -p /var/lib/$(dirname $i) -m 755
