From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/libvirtd: generate firmware json for ovmf
Date: Fri, 07 Mar 2025 02:44:55 +0000
Message-ID: <387785.patch.8d967c5b60db@nixpkgs.nixlore.dev>
In-Reply-To: <387785@nixpkgs.nixlore.dev>
References: <387785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387785/commits/8d967c5b60db310125a92889b46138033de8143d
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/libvirtd.nix | 66 ++++++++++++++++++-----
 1 file changed, 53 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 02726ab145ed..90804fb07f0d 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -17,14 +17,6 @@ let
     ${cfg.extraConfig}
   '';
   qemuConfigFile = pkgs.writeText "qemu.conf" ''
-    ${optionalString cfg.qemu.ovmf.enable ''
-      nvram = [
-        "/run/libvirt/nix-ovmf/AAVMF_CODE.fd:/run/libvirt/nix-ovmf/AAVMF_VARS.fd",
-        "/run/libvirt/nix-ovmf/AAVMF_CODE.ms.fd:/run/libvirt/nix-ovmf/AAVMF_VARS.ms.fd",
-        "/run/libvirt/nix-ovmf/OVMF_CODE.fd:/run/libvirt/nix-ovmf/OVMF_VARS.fd",
-        "/run/libvirt/nix-ovmf/OVMF_CODE.ms.fd:/run/libvirt/nix-ovmf/OVMF_VARS.ms.fd"
-      ]
-    ''}
     ${optionalString (!cfg.qemu.runAsRoot) ''
       user = "qemu-libvirtd"
       group = "qemu-libvirtd"
@@ -34,6 +26,47 @@ let
   dirName = "libvirt";
   subDirs = list: [ dirName ] ++ map (e: "${dirName}/${e}") list;
 
+  jsonFormat = pkgs.formats.json { };
+  mkFirmwareJson =
+    p:
+    jsonFormat.generate "${lib.getName p}-json-${lib.getVersion p}" {
+      description = "OVMF UEFI firmware";
+      interface-types = [ "uefi" ];
+      mapping = {
+        device = "flash";
+        executable = {
+          filename = "/run/libvirt/nix-ovmf/${builtins.baseNameOf p.firmware}";
+          format = "raw";
+        };
+        nvram-template = {
+          filename = "/run/libvirt/nix-ovmf/${builtins.baseNameOf p.variables}";
+          format = "raw";
+        };
+      };
+      targets = [
+        {
+          architecture = p.stdenv.hostPlatform.qemuArch;
+          machines =
+            if p.stdenv.hostPlatform.isx86 then
+              [
+                "pc-q35-*"
+              ]
+              ++ lib.optional (!p.secureBoot) [ "pc-i440fx-*" ]
+            else
+              [ "virt-*" ];
+        }
+      ];
+      features =
+        [
+          "verbose-dynamic"
+        ]
+        ++ lib.optional p.stdenv.hostPlatform.isx86 "acpi-s3"
+        ++ lib.optional (!p.secureBoot) "amd-sev"
+        ++ lib.optional p.secureBoot "secure-boot"
+        ++ lib.optional p.systemManagementModeRequired "requires-smm";
+      tags = [ ];
+    };
+
   ovmfModule = types.submodule {
     options = {
       enable = mkOption {
@@ -592,18 +625,25 @@ in
     # https://libvirt.org/daemons.html#monolithic-systemd-integration
     systemd.sockets.libvirtd.wantedBy = [ "sockets.target" ];
 
-    systemd.tmpfiles.rules =
+    systemd.tmpfiles.settings.libvirtd =
       let
         vhostUserCollection = pkgs.buildEnv {
           name = "vhost-user";
           paths = cfg.qemu.vhostUserPackages;
           pathsToLink = [ "/share/qemu/vhost-user" ];
         };
+        firmwareCollection = pkgs.linkFarm "qemu-firmware" (
+          map (p: {
+            name = "${p.name}.json";
+            path = mkFirmwareJson p;
+          }) cfg.qemu.ovmf.packages
+        );
       in
-      [
-        "L+ /var/lib/qemu/vhost-user - - - - ${vhostUserCollection}/share/qemu/vhost-user"
-        "L+ /var/lib/qemu/firmware - - - - ${cfg.qemu.package}/share/qemu/firmware"
-      ];
+      {
+        "/var/lib/qemu/vhost-user"."L+".argument = "${vhostUserCollection}/share/qmeu/vhost-user";
+        "/var/lib/qemu/firmware"."L+".argument =
+          if cfg.qemu.ovmf.enable then "${firmwareCollection}" else "${cfg.qemu.package}/share/qmeu/firmware";
+      };
 
     security.polkit = {
       enable = true;
