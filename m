From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/xen: format with nixfmt-rfc-style
Date: Fri, 05 Jul 2024 22:17:02 +0000
Message-ID: <324911.patch.c3fa24524573@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911/commits/c3fa24524573dad1076d6a37db8d3d893e84dd2b
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/modules/virtualisation/xen-dom0.nix | 408 ++++++++++++----------
 1 file changed, 233 insertions(+), 175 deletions(-)

diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
index 2fb8c6cd4566..56369089473a 100644
--- a/nixos/modules/virtualisation/xen-dom0.nix
+++ b/nixos/modules/virtualisation/xen-dom0.nix
@@ -1,6 +1,11 @@
 # Xen hypervisor (Dom0) support.
 
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 with lib;
 
@@ -10,27 +15,41 @@ in
 
 {
   imports = [
-    (mkRemovedOptionModule [ "virtualisation" "xen" "qemu" ] "You don't need this option anymore, it will work without it.")
-    (mkRenamedOptionModule [ "virtualisation" "xen" "qemu-package" ] [ "virtualisation" "xen" "package-qemu" ])
+    (mkRemovedOptionModule [
+      "virtualisation"
+      "xen"
+      "qemu"
+    ] "You don't need this option anymore, it will work without it.")
+    (mkRenamedOptionModule
+      [
+        "virtualisation"
+        "xen"
+        "qemu-package"
+      ]
+      [
+        "virtualisation"
+        "xen"
+        "package-qemu"
+      ]
+    )
   ];
 
   ###### interface
 
   options = {
 
-    virtualisation.xen.enable =
-      mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-            Setting this option enables the Xen hypervisor, a
-            virtualisation technology that allows multiple virtual
-            machines, known as *domains*, to run
-            concurrently on the physical machine.  NixOS runs as the
-            privileged *Domain 0*.  This option
-            requires a reboot to take effect.
-          '';
-      };
+    virtualisation.xen.enable = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        Setting this option enables the Xen hypervisor, a
+        virtualisation technology that allows multiple virtual
+        machines, known as *domains*, to run
+        concurrently on the physical machine.  NixOS runs as the
+        privileged *Domain 0*.  This option
+        requires a reboot to take effect.
+      '';
+    };
 
     virtualisation.xen.package = mkOption {
       type = types.package;
@@ -39,7 +58,10 @@ in
       description = ''
         The package used for Xen binary.
       '';
-      relatedPackages = [ "xen" "xen-light" ];
+      relatedPackages = [
+        "xen"
+        "xen-light"
+      ];
     };
 
     virtualisation.xen.package-qemu = mkOption {
@@ -49,110 +71,109 @@ in
       description = ''
         The package with qemu binaries for dom0 qemu and xendomains.
       '';
-      relatedPackages = [ "xen"
-                          { name = "qemu_xen-light"; comment = "For use with pkgs.xen-light."; }
-                        ];
+      relatedPackages = [
+        "xen"
+        {
+          name = "qemu_xen-light";
+          comment = "For use with pkgs.xen-light.";
+        }
+      ];
     };
 
-    virtualisation.xen.bootParams =
-      mkOption {
-        default = [];
-        type = types.listOf types.str;
-        description =
-          ''
-            Parameters passed to the Xen hypervisor at boot time.
-          '';
-      };
+    virtualisation.xen.bootParams = mkOption {
+      default = [ ];
+      type = types.listOf types.str;
+      description = ''
+        Parameters passed to the Xen hypervisor at boot time.
+      '';
+    };
 
-    virtualisation.xen.domain0MemorySize =
-      mkOption {
-        default = 0;
-        example = 512;
-        type = types.addCheck types.int (n: n >= 0);
-        description =
-          ''
-            Amount of memory (in MiB) allocated to Domain 0 on boot.
-            If set to 0, all memory is assigned to Domain 0.
-          '';
-      };
+    virtualisation.xen.domain0MemorySize = mkOption {
+      default = 0;
+      example = 512;
+      type = types.addCheck types.int (n: n >= 0);
+      description = ''
+        Amount of memory (in MiB) allocated to Domain 0 on boot.
+        If set to 0, all memory is assigned to Domain 0.
+      '';
+    };
 
     virtualisation.xen.bridge = {
-        name = mkOption {
-          default = "xenbr0";
-          type = types.str;
-          description = ''
-              Name of bridge the Xen domUs connect to.
-            '';
-        };
-
-        address = mkOption {
-          type = types.str;
-          default = "172.16.0.1";
-          description = ''
-            IPv4 address of the bridge.
-          '';
-        };
-
-        prefixLength = mkOption {
-          type = types.addCheck types.int (n: n >= 0 && n <= 32);
-          default = 16;
-          description = ''
-            Subnet mask of the bridge interface, specified as the number of
-            bits in the prefix (`24`).
-            A DHCP server will provide IP addresses for the whole, remaining
-            subnet.
-          '';
-        };
-
-        forwardDns = mkOption {
-          type = types.bool;
-          default = false;
-          description = ''
-            If set to `true`, the DNS queries from the
-            hosts connected to the bridge will be forwarded to the DNS
-            servers specified in /etc/resolv.conf .
-            '';
-        };
+      name = mkOption {
+        default = "xenbr0";
+        type = types.str;
+        description = ''
+          Name of bridge the Xen domUs connect to.
+        '';
+      };
 
+      address = mkOption {
+        type = types.str;
+        default = "172.16.0.1";
+        description = ''
+          IPv4 address of the bridge.
+        '';
       };
 
-    virtualisation.xen.stored =
-      mkOption {
-        type = types.path;
-        description =
-          ''
-            Xen Store daemon to use. Defaults to oxenstored of the xen package.
-          '';
+      prefixLength = mkOption {
+        type = types.addCheck types.int (n: n >= 0 && n <= 32);
+        default = 16;
+        description = ''
+          Subnet mask of the bridge interface, specified as the number of
+          bits in the prefix (`24`).
+          A DHCP server will provide IP addresses for the whole, remaining
+          subnet.
+        '';
       };
 
+      forwardDns = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          If set to `true`, the DNS queries from the
+          hosts connected to the bridge will be forwarded to the DNS
+          servers specified in /etc/resolv.conf .
+        '';
+      };
+
+    };
+
+    virtualisation.xen.stored = mkOption {
+      type = types.path;
+      description = ''
+        Xen Store daemon to use. Defaults to oxenstored of the xen package.
+      '';
+    };
+
     virtualisation.xen.domains = {
-        extraConfig = mkOption {
-          type = types.lines;
-          default = "";
-          description =
-            ''
-              Options defined here will override the defaults for xendomains.
-              The default options can be seen in the file included from
-              /etc/default/xendomains.
-            '';
-          };
+      extraConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = ''
+          Options defined here will override the defaults for xendomains.
+          The default options can be seen in the file included from
+          /etc/default/xendomains.
+        '';
       };
+    };
 
     virtualisation.xen.trace = mkEnableOption "Xen tracing";
 
   };
 
-
   ###### implementation
 
   config = mkIf cfg.enable {
-    assertions = [ {
-      assertion = pkgs.stdenv.isx86_64;
-      message = "Xen currently not supported on ${pkgs.stdenv.hostPlatform.system}";
-    } {
-      assertion = config.boot.loader.grub.enable && (config.boot.loader.grub.efiSupport == false);
-      message = "Xen currently does not support EFI boot";
-    } ];
+    assertions = [
+      {
+        assertion = pkgs.stdenv.isx86_64;
+        message = "Xen currently not supported on ${pkgs.stdenv.hostPlatform.system}";
+      }
+      {
+        assertion = config.boot.loader.grub.enable && (config.boot.loader.grub.efiSupport == false);
+        message = "Xen currently does not support EFI boot";
+      }
+    ];
 
     virtualisation.xen.package = mkDefault pkgs.xen;
     virtualisation.xen.package-qemu = mkDefault pkgs.xen;
@@ -160,13 +181,30 @@ in
 
     environment.systemPackages = [ cfg.package ];
 
-    boot.kernelModules =
-      [ "xen-evtchn" "xen-gntdev" "xen-gntalloc" "xen-blkback" "xen-netback"
-        "xen-pciback" "evtchn" "gntdev" "netbk" "blkbk" "xen-scsibk"
-        "usbbk" "pciback" "xen-acpi-processor" "blktap2" "tun" "netxen_nic"
-        "xen_wdt" "xen-acpi-processor" "xen-privcmd" "xen-scsiback"
-        "xenfs"
-      ];
+    boot.kernelModules = [
+      "xen-evtchn"
+      "xen-gntdev"
+      "xen-gntalloc"
+      "xen-blkback"
+      "xen-netback"
+      "xen-pciback"
+      "evtchn"
+      "gntdev"
+      "netbk"
+      "blkbk"
+      "xen-scsibk"
+      "usbbk"
+      "pciback"
+      "xen-acpi-processor"
+      "blktap2"
+      "tun"
+      "netxen_nic"
+      "xen_wdt"
+      "xen-acpi-processor"
+      "xen-privcmd"
+      "xen-scsiback"
+      "xenfs"
+    ];
 
     # The xenfs module is needed in system.activationScripts.xen, but
     # the modprobe command there fails silently. Include xenfs in the
@@ -180,51 +218,51 @@ in
     # Increase the number of loopback devices from the default (8),
     # which is way too small because every VM virtual disk requires a
     # loopback device.
-    boot.extraModprobeConfig =
-      ''
-        options loop max_loop=64
-      '';
+    boot.extraModprobeConfig = ''
+      options loop max_loop=64
+    '';
 
-    virtualisation.xen.bootParams = [] ++
-      optionals cfg.trace [ "loglvl=all" "guest_loglvl=all" ] ++
-      optional (cfg.domain0MemorySize != 0) "dom0_mem=${toString cfg.domain0MemorySize}M";
-
-    system.extraSystemBuilderCmds =
-      ''
-        ln -s ${cfg.package}/boot/xen.gz $out/xen.gz
-        echo "${toString cfg.bootParams}" > $out/xen-params
-      '';
+    virtualisation.xen.bootParams =
+      [ ]
+      ++ optionals cfg.trace [
+        "loglvl=all"
+        "guest_loglvl=all"
+      ]
+      ++ optional (cfg.domain0MemorySize != 0) "dom0_mem=${toString cfg.domain0MemorySize}M";
+
+    system.extraSystemBuilderCmds = ''
+      ln -s ${cfg.package}/boot/xen.gz $out/xen.gz
+      echo "${toString cfg.bootParams}" > $out/xen-params
+    '';
 
     # Mount the /proc/xen pseudo-filesystem.
-    system.activationScripts.xen =
-      ''
-        if [ -d /proc/xen ]; then
-            ${pkgs.kmod}/bin/modprobe xenfs 2> /dev/null
-            ${pkgs.util-linux}/bin/mountpoint -q /proc/xen || \
-                ${pkgs.util-linux}/bin/mount -t xenfs none /proc/xen
-        fi
-      '';
+    system.activationScripts.xen = ''
+      if [ -d /proc/xen ]; then
+          ${pkgs.kmod}/bin/modprobe xenfs 2> /dev/null
+          ${pkgs.util-linux}/bin/mountpoint -q /proc/xen || \
+              ${pkgs.util-linux}/bin/mount -t xenfs none /proc/xen
+      fi
+    '';
 
     # Domain 0 requires a pvops-enabled kernel.
-    system.requiredKernelConfig = with config.lib.kernelConfig;
-      [ (isYes "XEN")
-        (isYes "X86_IO_APIC")
-        (isYes "ACPI")
-        (isYes "XEN_DOM0")
-        (isYes "PCI_XEN")
-        (isYes "XEN_DEV_EVTCHN")
-        (isYes "XENFS")
-        (isYes "XEN_COMPAT_XENFS")
-        (isYes "XEN_SYS_HYPERVISOR")
-        (isYes "XEN_GNTDEV")
-        (isYes "XEN_BACKEND")
-        (isModule "XEN_NETDEV_BACKEND")
-        (isModule "XEN_BLKDEV_BACKEND")
-        (isModule "XEN_PCIDEV_BACKEND")
-        (isYes "XEN_BALLOON")
-        (isYes "XEN_SCRUB_PAGES")
-      ];
-
+    system.requiredKernelConfig = with config.lib.kernelConfig; [
+      (isYes "XEN")
+      (isYes "X86_IO_APIC")
+      (isYes "ACPI")
+      (isYes "XEN_DOM0")
+      (isYes "PCI_XEN")
+      (isYes "XEN_DEV_EVTCHN")
+      (isYes "XENFS")
+      (isYes "XEN_COMPAT_XENFS")
+      (isYes "XEN_SYS_HYPERVISOR")
+      (isYes "XEN_GNTDEV")
+      (isYes "XEN_BACKEND")
+      (isModule "XEN_NETDEV_BACKEND")
+      (isModule "XEN_BLKDEV_BACKEND")
+      (isModule "XEN_PCIDEV_BACKEND")
+      (isYes "XEN_BALLOON")
+      (isYes "XEN_SCRUB_PAGES")
+    ];
 
     environment.etc =
       {
@@ -244,12 +282,18 @@ in
     # Xen provides udev rules.
     services.udev.packages = [ cfg.package ];
 
-    services.udev.path = [ pkgs.bridge-utils pkgs.iproute2 ];
+    services.udev.path = [
+      pkgs.bridge-utils
+      pkgs.iproute2
+    ];
 
     systemd.services.xen-store = {
       description = "Xen Store Daemon";
       wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" "xen-store.socket" ];
+      after = [
+        "network.target"
+        "xen-store.socket"
+      ];
       requires = [ "xen-store.socket" ];
       preStart = ''
         export XENSTORED_ROOTDIR="/var/lib/xenstored"
@@ -259,19 +303,23 @@ in
         mkdir -p /var/log/xen # Running xl requires /var/log/xen and /var/lib/xen,
         mkdir -p /var/lib/xen # so we create them here unconditionally.
         grep -q control_d /proc/xen/capabilities
-        '';
-      serviceConfig = if (builtins.compareVersions cfg.package.version "4.8" < 0) then
-        { ExecStart = ''
-            ${cfg.stored}${optionalString cfg.trace " -T /var/log/xen/xenstored-trace.log"} --no-fork
+      '';
+      serviceConfig =
+        if (builtins.compareVersions cfg.package.version "4.8" < 0) then
+          {
+            ExecStart = ''
+              ${cfg.stored}${optionalString cfg.trace " -T /var/log/xen/xenstored-trace.log"} --no-fork
             '';
-        } else {
-          ExecStart = ''
-            ${cfg.package}/etc/xen/scripts/launch-xenstore
+          }
+        else
+          {
+            ExecStart = ''
+              ${cfg.package}/etc/xen/scripts/launch-xenstore
             '';
-          Type            = "notify";
-          RemainAfterExit = true;
-          NotifyAccess    = "all";
-        };
+            Type = "notify";
+            RemainAfterExit = true;
+            NotifyAccess = "all";
+          };
       postStart = ''
         ${optionalString (builtins.compareVersions cfg.package.version "4.8" < 0) ''
           time=0
@@ -290,21 +338,23 @@ in
         ''}
         echo "executing xen-init-dom0"
         ${cfg.package}/lib/xen/bin/xen-init-dom0
-        '';
+      '';
     };
 
     systemd.sockets.xen-store = {
       description = "XenStore Socket for userspace API";
       wantedBy = [ "sockets.target" ];
       socketConfig = {
-        ListenStream = [ "/var/run/xenstored/socket" "/var/run/xenstored/socket_ro" ];
+        ListenStream = [
+          "/var/run/xenstored/socket"
+          "/var/run/xenstored/socket_ro"
+        ];
         SocketMode = "0660";
         SocketUser = "root";
         SocketGroup = "root";
       };
     };
 
-
     systemd.services.xen-console = {
       description = "Xen Console Daemon";
       wantedBy = [ "multi-user.target" ];
@@ -314,17 +364,16 @@ in
         mkdir -p /var/run/xen
         ${optionalString cfg.trace "mkdir -p /var/log/xen"}
         grep -q control_d /proc/xen/capabilities
-        '';
+      '';
       serviceConfig = {
         ExecStart = ''
           ${cfg.package}/bin/xenconsoled\
             ${optionalString ((builtins.compareVersions cfg.package.version "4.8" >= 0)) " -i"}\
             ${optionalString cfg.trace " --log=all --log-dir=/var/log/xen"}
-          '';
+        '';
       };
     };
 
-
     systemd.services.xen-qemu = {
       description = "Xen Qemu Daemon";
       wantedBy = [ "multi-user.target" ];
@@ -334,21 +383,22 @@ in
         ${cfg.package-qemu}/${cfg.package-qemu.qemu-system-i386} \
            -xen-attach -xen-domid 0 -name dom0 -M xenpv \
            -nographic -monitor /dev/null -serial /dev/null -parallel /dev/null
-        '';
+      '';
     };
 
-
     systemd.services.xen-watchdog = {
       description = "Xen Watchdog Daemon";
       wantedBy = [ "multi-user.target" ];
-      after = [ "xen-qemu.service" "xen-domains.service" ];
+      after = [
+        "xen-qemu.service"
+        "xen-domains.service"
+      ];
       serviceConfig.ExecStart = "${cfg.package}/bin/xenwatchdogd 30 15";
       serviceConfig.Type = "forking";
       serviceConfig.RestartSec = "1";
       serviceConfig.Restart = "on-failure";
     };
 
-
     systemd.services.xen-bridge = {
       description = "Xen bridge";
       wantedBy = [ "multi-user.target" ];
@@ -429,19 +479,27 @@ in
       '';
     };
 
-
     systemd.services.xen-domains = {
       description = "Xen domains - automatically starts, saves and restores Xen domains";
       wantedBy = [ "multi-user.target" ];
-      after = [ "xen-bridge.service" "xen-qemu.service" ];
-      requires = [ "xen-bridge.service" "xen-qemu.service" ];
+      after = [
+        "xen-bridge.service"
+        "xen-qemu.service"
+      ];
+      requires = [
+        "xen-bridge.service"
+        "xen-qemu.service"
+      ];
       ## To prevent a race between dhcpcd and xend's bridge setup script
       ## (which renames eth* to peth* and recreates eth* as a virtual
       ## device), start dhcpcd after xend.
       before = [ "dhcpd.service" ];
       restartIfChanged = false;
       serviceConfig.RemainAfterExit = "yes";
-      path = [ cfg.package cfg.package-qemu ];
+      path = [
+        cfg.package
+        cfg.package-qemu
+      ];
       environment.XENDOM_CONFIG = "${cfg.package}/etc/sysconfig/xendomains";
       preStart = "mkdir -p /var/lock/subsys -m 755";
       serviceConfig.ExecStart = "${cfg.package}/etc/init.d/xendomains start";
