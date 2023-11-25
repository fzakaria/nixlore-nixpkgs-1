From: "LoveIsGrief" <loveisgrief@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init programs.gns3
Date: Sat, 25 Nov 2023 22:58:46 +0000
Message-ID: <270005.patch.27f62184229e@nixpkgs.nixlore.dev>
In-Reply-To: <270005@nixpkgs.nixlore.dev>
References: <270005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270005/commits/27f62184229e9e6c505d49e5ee95ef562477598a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNS3 is already a package, but it depends on a few other packages in order to function properly.
These are now managed by the programs.gns3 attribute.
---
 nixos/modules/programs/gns3.nix | 108 ++++++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 nixos/modules/programs/gns3.nix

diff --git a/nixos/modules/programs/gns3.nix b/nixos/modules/programs/gns3.nix
new file mode 100644
index 000000000000..863decfba162
--- /dev/null
+++ b/nixos/modules/programs/gns3.nix
@@ -0,0 +1,108 @@
+{ pkgs, config, lib, ... }:
+
+let
+  cfg = config.programs.gns3;
+  inherit(lib) literalExpression maintainers mdDoc mkEnableOption mkIf mkOption types;
+in
+{
+  options.programs.gns3 = {
+    enable = mkEnableOption (mdDoc "GUI for NS-3");
+
+    bridge.package = mkOption {
+      type = types.package;
+      default = pkgs.ubridge;
+      description = mdDoc "Network bridge for UDP tunnels, ethernet, ...";
+      defaultText = literalExpression "pkgs.ubridge";
+      relatedPackages = [
+        "ubridge"
+      ];
+    };
+
+    ciscoRouterPackage = mkOption {
+      type = types.package;
+      default = pkgs.dynamips;
+      description = mdDoc "Cisco router emulator to use";
+      defaultText = literalExpression "pkgs.dynamips";
+      relatedPackages = [
+        "dynamips"
+      ];
+    };
+
+    virtualisationPackage = mkOption {
+      type = types.package;
+      default = pkgs.qemu;
+      description = mdDoc "Emulator or hypervisor to use";
+      defaultText = literalExpression "pkgs.qemu";
+      relatedPackages = [
+        "qemu"
+        "virtualbox"
+      ];
+    };
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.gns3-gui;
+      description = mdDoc "GNS3 GUI package to use";
+      defaultText = literalExpression "pkgs.gns3-gui";
+      relatedPackages = [
+        "gns3-gui"
+      ];
+    };
+
+    serverPackage = mkOption {
+      type = types.package;
+      default = pkgs.gns3-server;
+      description = mdDoc "GNS3 server package to use";
+      defaultText = literalExpression "pkgs.gns3-server";
+      relatedPackages = [
+        "gns3-server"
+      ];
+    };
+
+    rdcPackage = mkOption {
+      type = types.package;
+      default = pkgs.turbovnc;
+      description = mdDoc "Remote Desktop Client to connect to appliance";
+      defaultText = literalExpression "pkgs.turbovnc";
+      relatedPackages = [
+        "libsForQt5.krdc"
+        "gnome.vinagre"
+        "remmina"
+        "turbovnc"
+        "virt-viewer"
+      ];
+    };
+
+    terminalPackage = mkOption {
+      type = types.package;
+      default = pkgs.xterm;
+      description = mdDoc "Which terminal emulator to use";
+      defaultText = literalExpression "pkgs.xterm";
+      relatedPackages = [
+        "gnome.gnome-terminal"
+        "kitty"
+        "konsole"
+        "mate.mate-terminal"
+        "roxterm"
+        "terminator"
+        "xfce.xfce4-terminal"
+        "xterm"
+      ];
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    environment.systemPackages = [
+      cfg.bridge.package
+      cfg.ciscoRouterPackage
+      cfg.package
+      cfg.serverPackage
+      cfg.rdcPackage
+      cfg.terminalPackage
+    ];
+
+  };
+
+  meta.maintainers = with maintainers; [ loveisgrief ];
+}
