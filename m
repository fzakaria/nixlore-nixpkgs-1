From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/autoUpgrade: Add reboot with kexec support
Date: Thu, 08 May 2025 21:11:55 +0000
Message-ID: <405368.patch.92ead0625c3e@nixpkgs.nixlore.dev>
In-Reply-To: <405368@nixpkgs.nixlore.dev>
References: <405368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405368/commits/92ead0625c3eef28745e99c8c3618a8c4643dc2c
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add support to reboot the system after a successful upgrade by using
kexec.
---
 nixos/modules/tasks/auto-upgrade.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 4effda9ef4cd..058b10cbd5d6 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -114,6 +114,14 @@ in
         '';
       };
 
+      useKexecForReboot = lib.mkOption {
+        default = false;
+        type = lib.types.bool;
+        description = ''
+          Use kexec to reboot into the new kernel instead of a regular reboot.
+        '';
+      };
+
       randomizedDelaySec = lib.mkOption {
         default = "0";
         type = lib.types.str;
@@ -244,7 +252,6 @@ in
           nixos-rebuild = "${config.system.build.nixos-rebuild}/bin/nixos-rebuild";
           date = "${pkgs.coreutils}/bin/date";
           readlink = "${pkgs.coreutils}/bin/readlink";
-          shutdown = "${config.systemd.package}/bin/shutdown";
           upgradeFlag = lib.optional (cfg.channel == null && cfg.upgrade) "--upgrade";
         in
         if cfg.allowReboot then
@@ -285,7 +292,19 @@ in
                 echo "Outside of configured reboot window, skipping."
             ''}
             else
-              ${shutdown} -r +1
+              ${
+                if cfg.useKexecForReboot then
+                  ''
+                    initrd="${config.system.build.initialRamdisk}/${config.system.boot.loader.initrdFile}"
+                    cmdline="init=$initrd ${toString config.boot.kernelParams}"
+                    ${lib.getExe pkgs.kexec-tools} -l "${config.boot.kernelPackages.kernel}/${config.system.boot.loader.kernelFile}" --initrd="$initrd" --command-line="$cmdline"
+                    ${lib.getExe' config.systemd.package "systemctl"} kexec
+                  ''
+                else
+                  ''
+                    ${config.systemd.package}/bin/shutdown -r +1
+                  ''
+              }
             fi
           ''
         else
