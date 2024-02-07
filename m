From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/system/boot/initrd-network: remove scripted initrd support
Date: Wed, 07 Feb 2024 18:39:49 +0000
Message-ID: <287043.patch.0f2e545ac70f@nixpkgs.nixlore.dev>
In-Reply-To: <287043@nixpkgs.nixlore.dev>
References: <287043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287043/commits/0f2e545ac70f107a9558abe7cd6e685970faf2f3
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, the module becomes quite trivial, this is on purpose, large refactors are *very bad idea*
when doing such surgical operations.

Please divert all your bikeshedding on how this module should look like in a further PR or send me a readable
patch.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/modules/system/boot/initrd-network.nix | 117 -------------------
 1 file changed, 117 deletions(-)

diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
index 88ba43caf003..24ee5c2e1258 100644
--- a/nixos/modules/system/boot/initrd-network.nix
+++ b/nixos/modules/system/boot/initrd-network.nix
@@ -3,46 +3,8 @@
 with lib;
 
 let
-
   cfg = config.boot.initrd.network;
-
-  dhcpInterfaces = lib.attrNames (lib.filterAttrs (iface: v: v.useDHCP == true) (config.networking.interfaces or {}));
-  doDhcp = cfg.udhcpc.enable || dhcpInterfaces != [];
-  dhcpIfShellExpr = if config.networking.useDHCP || cfg.udhcpc.enable
-                      then "$(ls /sys/class/net/ | grep -v ^lo$)"
-                      else lib.concatMapStringsSep " " lib.escapeShellArg dhcpInterfaces;
-
-  udhcpcScript = pkgs.writeScript "udhcp-script"
-    ''
-      #! /bin/sh
-      if [ "$1" = bound ]; then
-        ip address add "$ip/$mask" dev "$interface"
-        if [ -n "$mtu" ]; then
-          ip link set mtu "$mtu" dev "$interface"
-        fi
-        if [ -n "$staticroutes" ]; then
-          echo "$staticroutes" \
-            | sed -r "s@(\S+) (\S+)@ ip route add \"\1\" via \"\2\" dev \"$interface\" ; @g" \
-            | sed -r "s@ via \"0\.0\.0\.0\"@@g" \
-            | /bin/sh
-        fi
-        if [ -n "$router" ]; then
-          ip route add "$router" dev "$interface" # just in case if "$router" is not within "$ip/$mask" (e.g. Hetzner Cloud)
-          ip route add default via "$router" dev "$interface"
-        fi
-        if [ -n "$dns" ]; then
-          rm -f /etc/resolv.conf
-          for server in $dns; do
-            echo "nameserver $server" >> /etc/resolv.conf
-          done
-        fi
-      fi
-    '';
-
-  udhcpcArgs = toString cfg.udhcpc.extraArgs;
-
 in
-
 {
 
   options = {
@@ -54,9 +16,6 @@ in
         Add network connectivity support to initrd. The network may be
         configured using the `ip` kernel parameter,
         as described in [the kernel documentation](https://www.kernel.org/doc/Documentation/filesystems/nfs/nfsroot.txt).
-        Otherwise, if
-        {option}`networking.useDHCP` is enabled, an IP address
-        is acquired using DHCP.
 
         You should add the module(s) required for your network card to
         boot.initrd.availableKernelModules.
@@ -78,85 +37,9 @@ in
         because the systemd-networkd documentation suggests it.
       '';
     };
-
-    boot.initrd.network.udhcpc.enable = mkOption {
-      default = config.networking.useDHCP && !config.boot.initrd.systemd.enable;
-      defaultText = "networking.useDHCP";
-      type = types.bool;
-      description = lib.mdDoc ''
-        Enables the udhcpc service during stage 1 of the boot process. This
-        defaults to {option}`networking.useDHCP`. Therefore, this useful if
-        useDHCP is off but the initramfs should do dhcp.
-      '';
-    };
-
-    boot.initrd.network.udhcpc.extraArgs = mkOption {
-      default = [];
-      type = types.listOf types.str;
-      description = lib.mdDoc ''
-        Additional command-line arguments passed verbatim to
-        udhcpc if {option}`boot.initrd.network.enable` and
-        {option}`boot.initrd.network.udhcpc.enable` are enabled.
-      '';
-    };
-
-    boot.initrd.network.postCommands = mkOption {
-      default = "";
-      type = types.lines;
-      description = lib.mdDoc ''
-        Shell commands to be executed after stage 1 of the
-        boot has initialised the network.
-      '';
-    };
-
-
   };
 
   config = mkIf cfg.enable {
-
     boot.initrd.kernelModules = [ "af_packet" ];
-
-    boot.initrd.extraUtilsCommands = mkIf (!config.boot.initrd.systemd.enable) ''
-      copy_bin_and_libs ${pkgs.klibc}/lib/klibc/bin.static/ipconfig
-    '';
-
-    boot.initrd.preLVMCommands = mkIf (!config.boot.initrd.systemd.enable) (mkBefore (
-      # Search for interface definitions in command line.
-      ''
-        ifaces=""
-        for o in $(cat /proc/cmdline); do
-          case $o in
-            ip=*)
-              ipconfig $o && ifaces="$ifaces $(echo $o | cut -d: -f6)"
-              ;;
-          esac
-        done
-      ''
-
-      # Otherwise, use DHCP.
-      + optionalString doDhcp ''
-        # Bring up all interfaces.
-        for iface in ${dhcpIfShellExpr}; do
-          echo "bringing up network interface $iface..."
-          ip link set dev "$iface" up && ifaces="$ifaces $iface"
-        done
-
-        # Acquire DHCP leases.
-        for iface in ${dhcpIfShellExpr}; do
-          echo "acquiring IP address via DHCP on $iface..."
-          udhcpc --quit --now -i $iface -O staticroutes --script ${udhcpcScript} ${udhcpcArgs}
-        done
-      ''
-
-      + cfg.postCommands));
-
-    boot.initrd.postMountCommands = mkIf (cfg.flushBeforeStage2 && !config.boot.initrd.systemd.enable) ''
-      for iface in $ifaces; do
-        ip address flush dev "$iface"
-        ip link set dev "$iface" down
-      done
-    '';
-
   };
-
 }
