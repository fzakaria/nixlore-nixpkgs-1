From: "MdotAmaan" <mdotamaan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/orca-slicer: add openFirewall option
Date: Sat, 07 Dec 2024 00:16:03 +0000
Message-ID: <362630.patch.1b4571a19cb6@nixpkgs.nixlore.dev>
In-Reply-To: <362630@nixpkgs.nixlore.dev>
References: <362630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362630/commits/1b4571a19cb6183458a148df55c39ab7e0b11641
X-GitHub-Login: MdotAmaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix          |  1 +
 nixos/modules/programs/orca-slicer.nix | 38 ++++++++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 nixos/modules/programs/orca-slicer.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index eaff9dc318df..ba384802999e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -263,6 +263,7 @@
   ./programs/oblogout.nix
   ./programs/oddjobd.nix
   ./programs/openvpn3.nix
+  ./programs/orca-slicer.nix
   ./programs/obs-studio.nix
   ./programs/partition-manager.nix
   ./programs/pay-respects.nix
diff --git a/nixos/modules/programs/orca-slicer.nix b/nixos/modules/programs/orca-slicer.nix
new file mode 100644
index 000000000000..98064ebb57a0
--- /dev/null
+++ b/nixos/modules/programs/orca-slicer.nix
@@ -0,0 +1,38 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.orca-slicer;
+in
+{
+  options = {
+    programs.orca-slicer = {
+      enable = lib.mkEnableOption "G-code generator for 3D printers (Bambu, Prusa, Voron, VzBot, RatRig, Creality, etc.)";
+      package = lib.mkPackageOption pkgs "orca-slicer" { };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to enable multicast ports in the firewall to discover printers on the LAN
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      extraCommands = ''
+        iptables -I INPUT -m pkttype --pkt-type multicast -j ACCEPT
+        iptables -A INPUT -m pkttype --pkt-type multicast -j ACCEPT
+        iptables -I INPUT -p udp -m udp --match multiport --dports 1990,2021 -j ACCEPT
+      '';
+    };
+  };
+}
