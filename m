From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/luksroot: add timeout support for systemd-initrd
Date: Thu, 28 Nov 2024 16:13:25 +0000
Message-ID: <359882.patch.a8413bf80526@nixpkgs.nixlore.dev>
In-Reply-To: <359882@nixpkgs.nixlore.dev>
References: <359882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359882/commits/a8413bf805265b2214956f631b451929874fc6bc
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 86 +++++++++++++++-----------
 1 file changed, 51 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 1578947acb73..8afa2816fb50 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -1337,42 +1337,58 @@ in
     boot.initrd.systemd.services =
       let
         devicesWithClevis = filterAttrs (device: _: (hasAttr device clevis.devices)) luks.devices;
+        devicesWithTimeout = filterAttrs (_: dev: dev.timeout != null) luks.devices;
       in
-      mkIf (clevis.enable && systemd.enable) (
-        mapAttrs' (
-          name: _:
-          nameValuePair "cryptsetup-clevis-${name}" {
-            wantedBy = [ "systemd-cryptsetup@${utils.escapeSystemdPath name}.service" ];
-            before = [
-              "systemd-cryptsetup@${utils.escapeSystemdPath name}.service"
-              "initrd-switch-root.target"
-              "shutdown.target"
-            ];
-            wants = optional clevis.useTang "network-online.target";
-            after = [
-              "systemd-modules-load.service"
-              "tpm2.target"
-            ]
-            ++ optional clevis.useTang "network-online.target";
-            script = ''
-              mkdir -p /clevis-${name}
-              mount -t ramfs none /clevis-${name}
-              umask 277
-              clevis decrypt < /etc/clevis/${name}.jwe > /clevis-${name}/decrypted
-            '';
-            conflicts = [
-              "initrd-switch-root.target"
-              "shutdown.target"
-            ];
-            unitConfig.DefaultDependencies = "no";
-            serviceConfig = {
-              Type = "oneshot";
-              RemainAfterExit = true;
-              ExecStop = "${config.boot.initrd.systemd.package.util-linux}/bin/umount /clevis-${name}";
-            };
-          }
-        ) devicesWithClevis
-      );
+      mkMerge [
+        (mkIf (clevis.enable && systemd.enable) (
+          mapAttrs' (
+            name: _:
+            nameValuePair "cryptsetup-clevis-${name}" {
+              wantedBy = [ "systemd-cryptsetup@${utils.escapeSystemdPath name}.service" ];
+              before = [
+                "systemd-cryptsetup@${utils.escapeSystemdPath name}.service"
+                "initrd-switch-root.target"
+                "shutdown.target"
+              ];
+              wants = optional clevis.useTang "network-online.target";
+              after = [
+                "systemd-modules-load.service"
+                "tpm2.target"
+              ]
+              ++ optional clevis.useTang "network-online.target";
+              script = ''
+                mkdir -p /clevis-${name}
+                mount -t ramfs none /clevis-${name}
+                umask 277
+                clevis decrypt < /etc/clevis/${name}.jwe > /clevis-${name}/decrypted
+              '';
+              conflicts = [
+                "initrd-switch-root.target"
+                "shutdown.target"
+              ];
+              unitConfig.DefaultDependencies = "no";
+              serviceConfig = {
+                Type = "oneshot";
+                RemainAfterExit = true;
+                ExecStop = "${config.boot.initrd.systemd.package.util-linux}/bin/umount /clevis-${name}";
+              };
+            }
+          ) devicesWithClevis
+        ))
+
+        (mkIf systemd.enable (
+          mapAttrs' (
+            name: dev:
+            nameValuePair "systemd-cryptsetup@${utils.escapeSystemdPath name}" {
+              overrideStrategy = "asDropin";
+              unitConfig = {
+                JobTimeoutSec = dev.timeout;
+                JobTimeoutAction = "poweroff";
+              };
+            }
+          ) devicesWithTimeout
+        ))
+      ];
 
     environment.systemPackages = [ pkgs.cryptsetup ];
   };
