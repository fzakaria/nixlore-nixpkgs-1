From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/tcpdump: init
Date: Tue, 19 Nov 2024 10:04:14 +0000
Message-ID: <357214.patch.f95adbe186d2@nixpkgs.nixlore.dev>
In-Reply-To: <357214@nixpkgs.nixlore.dev>
References: <357214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357214/commits/f95adbe186d2c2df2ca50d93cf23411d925a781c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb42ef0c24564082056a5ae54cdf52902bda58fd)
---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/programs/tcpdump.nix | 30 ++++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 nixos/modules/programs/tcpdump.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1e06ed2e9277..497ac96eec00 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -296,6 +296,7 @@
   ./programs/sysdig.nix
   ./programs/system-config-printer.nix
   ./programs/systemtap.nix
+  ./programs/tcpdump.nix
   ./programs/thefuck.nix
   ./programs/thunar.nix
   ./programs/thunderbird.nix
diff --git a/nixos/modules/programs/tcpdump.nix b/nixos/modules/programs/tcpdump.nix
new file mode 100644
index 000000000000..428ac9e741d6
--- /dev/null
+++ b/nixos/modules/programs/tcpdump.nix
@@ -0,0 +1,30 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.programs.tcpdump;
+in {
+  options = {
+    programs.tcpdump = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to configure a setcap wrapper for tcpdump.
+          To use it, add your user to the `pcap` group.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    security.wrappers.tcpdump = {
+      owner = "root";
+      group = "pcap";
+      capabilities = "cap_net_raw+p";
+      permissions = "u+rx,g+x";
+      source = lib.getExe pkgs.tcpdump;
+    };
+
+    users.groups.pcap = { };
+  };
+}
