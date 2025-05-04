From: "Patrick Steinhardt" <ps@pks.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/firewall: add optional filter for outgoing traffic
Date: Sun, 04 May 2025 09:00:11 +0000
Message-ID: <404072.patch.41dcba9f9723@nixpkgs.nixlore.dev>
In-Reply-To: <404072@nixpkgs.nixlore.dev>
References: <404072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404072/commits/41dcba9f9723fbafc2757e014473eeb018edb1f8
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the firewall module is able to filter incoming traffic as well as
forwarding, one notable omission is that it cannot filter outgoing
traffic at all. There are some use cases for this though, for example:

  - To ensure that machines that use a global VPN will only ever use
    the VPN to send data.

  - To ensure that servers won't be able to send data except for the
    specific services that they provide.

Introduce a new "networking.firewall.filterOutput" option that allows
administrators to configure an outgoing firewall. The options provided
by this module mirror the same options that we have for incoming
traffic:

  - "allowTCPPorts", "allowUDPPorts", "allowTCPPortRange" as well as
    "allowUDPPortRange" configure which outgoing TCP and UDP ports are
    accepted.

  - "interfaces" allows to configure which destination TCP and UDP ports
    are accepted on a specific interface.

  - "trustedInterfaces" allows to configure trusted interfaces on which
    outgoing data is always accepted. As with incoming traffic, "lo" is
    marked as trusted interface by default.

  - "extraRules" allows to configure specific rules that cannot be
    configured via any of the above options.

Most of the rules could in theory work with both iptables and nftables.
For now though, they are only implemented for nftables.
---
 doc/release-notes/rl-2511.section.md          |  3 +
 .../services/networking/firewall-nftables.nix | 60 +++++++++++++++++
 .../modules/services/networking/firewall.nix  | 65 +++++++++++++++++++
 3 files changed, 128 insertions(+)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index a30f582a0057..027a219a640d 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -384,6 +384,9 @@
 
 - `dragonflydb` has been updated from version 0.1.0 to version 1.34.2.
 
+- The nftables-based firewall has learned to filter outgoing traffic with the
+  new `networking.firewall.filterOutgoing` options.
+
 ## Nixpkgs Library {#sec-nixpkgs-release-25.11-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
index 194c8ee9854b..bbc9e476edc8 100644
--- a/nixos/modules/services/networking/firewall-nftables.nix
+++ b/nixos/modules/services/networking/firewall-nftables.nix
@@ -9,6 +9,9 @@ let
   cfg = config.networking.firewall;
 
   incomingTrustedInterfaces = lib.concatStringsSep ", " (map (x: ''"${x}"'') cfg.trustedInterfaces);
+  outgoingTrustedInterfaces = lib.concatStringsSep ", " (
+    map (x: ''"${x}"'') cfg.filterOutput.trustedInterfaces
+  );
 
   portsToNftSet =
     ports: portRanges:
@@ -176,6 +179,63 @@ in
 
       }
 
+      ${lib.optionalString cfg.filterOutput.enabled ''
+        chain output {
+          type filter hook output priority filter; policy drop;
+
+          ${lib.optionalString (
+            outgoingTrustedInterfaces != ""
+          ) ''oifname { ${outgoingTrustedInterfaces} } accept comment "trusted interfaces"''}
+
+          ip6 nexthdr icmpv6 accept comment "Accept all ICMPv6 messages."
+
+          ct state vmap {
+            invalid : drop,
+            established : accept,
+            related : accept,
+            new : jump output-allow,
+          }
+
+          ${lib.optionalString cfg.logRefusedConnections ''
+            tcp flags syn / fin,syn,rst,ack log level info prefix "refused outgoing connection: "
+          ''}
+          ${lib.optionalString (cfg.logRefusedPackets && !cfg.logRefusedUnicastsOnly) ''
+            pkttype broadcast log level info prefix "refused outgoing broadcast: "
+            pkttype multicast log level info prefix "refused outgoing multicast: "
+          ''}
+          ${lib.optionalString cfg.logRefusedPackets ''
+            pkttype host log level info prefix "refused outgoing packet: "
+          ''}
+        }
+
+        chain output-allow {
+          ${lib.concatStrings (
+            lib.mapAttrsToList (
+              iface: cfg:
+              let
+                ifaceExpr = lib.optionalString (iface != "default") "oifname ${iface}";
+                tcpSet = portsToNftSet cfg.allowedTCPPorts cfg.allowedTCPPortRanges;
+                udpSet = portsToNftSet cfg.allowedUDPPorts cfg.allowedUDPPortRanges;
+              in
+              ''
+                ${lib.optionalString (tcpSet != "") "${ifaceExpr} tcp dport { ${tcpSet} } accept"}
+                ${lib.optionalString (udpSet != "") "${ifaceExpr} udp dport { ${udpSet} } accept"}
+              ''
+            ) cfg.filterOutput.allInterfaces
+          )}
+
+          ${lib.optionalString cfg.allowPing ''
+            icmp type { echo-request, echo-reply } ${
+              lib.optionalString (cfg.pingLimit != null) "limit rate ${cfg.pingLimit}"
+            } accept comment "allow ping"
+          ''}
+
+          ip6 daddr fe80::/64 udp dport 547 accept comment "DHCPv6 client"
+
+          ${cfg.filterOutput.extraRules}
+        }
+      ''}
+
       ${lib.optionalString cfg.filterForward ''
         chain forward {
           type filter hook forward priority filter; policy drop;
diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 3d39d9bf6170..12231c12eceb 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -68,6 +68,56 @@ let
   };
 
   commonOptionsIncoming = commonOptions "incoming";
+  commonOptionsOutgoing = commonOptions "outgoing";
+
+  filterOutputOptions = {
+    enabled = lib.mkEnableOption "filtering for outgoing traffic";
+
+    interfaces = lib.mkOption {
+      default = { };
+      type = with lib.types; attrsOf (submodule [ { options = commonOptionsOutgoing; } ]);
+      description = ''
+        Interface-specific allowed outgoing ports.
+      '';
+    };
+
+    trustedInterfaces = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [ "enp0s2" ];
+      description = ''
+        Traffic leaving via these interfaces will be accepted
+        unconditionally. Traffic going into the loopback (lo)
+        interface will always be accepted.
+      '';
+    };
+
+    extraRules = lib.mkOption {
+      type = lib.types.lines;
+      default = "";
+      example = "oifname wg0 accept";
+      description = ''
+        Additional nftables rules to be appended to the output-allow
+        chain.
+
+        This option only works with the nftables based firewall.
+      '';
+    };
+
+    allInterfaces = lib.mkOption {
+      internal = true;
+      visible = false;
+      default = {
+        default = lib.mapAttrs (name: value: cfg.filterOutput.${name}) commonOptionsOutgoing;
+      }
+      // cfg.filterOutput.interfaces;
+      type = with lib.types; attrsOf (submodule [ { options = commonOptionsOutgoing; } ]);
+      description = ''
+        All open ports.
+      '';
+    };
+  }
+  // commonOptionsOutgoing;
 in
 
 {
@@ -235,6 +285,16 @@ in
         '';
       };
 
+      filterOutput = lib.mkOption {
+        type = lib.types.submodule { options = filterOutputOptions; };
+        default = { };
+        description = ''
+          Configure firewall for outgoing packages.
+
+          This option only works with the nftables based firewall.
+        '';
+      };
+
       filterForward = lib.mkOption {
         type = lib.types.bool;
         default = false;
@@ -327,6 +387,10 @@ in
         assertion = cfg.filterForward -> config.networking.nftables.enable;
         message = "filterForward only works with the nftables based firewall";
       }
+      {
+        assertion = cfg.filterOutput.enabled -> config.networking.nftables.enable;
+        message = "filterOutput.enabled only works with the nftables based firewall";
+      }
       {
         assertion =
           cfg.autoLoadConntrackHelpers -> lib.versionOlder config.boot.kernelPackages.kernel.version "6";
@@ -335,6 +399,7 @@ in
     ];
 
     networking.firewall.trustedInterfaces = [ "lo" ];
+    networking.firewall.filterOutput.trustedInterfaces = [ "lo" ];
 
     environment.systemPackages = [ cfg.package ] ++ cfg.extraPackages;
 
