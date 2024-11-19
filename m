From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/arp-scan: init
Date: Tue, 19 Nov 2024 10:04:13 +0000
Message-ID: <357214.patch.46c2ec11463b@nixpkgs.nixlore.dev>
In-Reply-To: <357214@nixpkgs.nixlore.dev>
References: <357214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357214/commits/46c2ec11463b06d13c1e83f0c838a46c841ad239
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 28291813168bbcad28f5f695c84b9d3ae470c69d)
---
 nixos/modules/module-list.nix       |  1 +
 nixos/modules/programs/arp-scan.nix | 26 ++++++++++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 nixos/modules/programs/arp-scan.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4977b6a73ec6..1e06ed2e9277 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -148,6 +148,7 @@
   ./programs/alvr.nix
   ./programs/appgate-sdp.nix
   ./programs/appimage.nix
+  ./programs/arp-scan.nix
   ./programs/atop.nix
   ./programs/ausweisapp.nix
   ./programs/autojump.nix
diff --git a/nixos/modules/programs/arp-scan.nix b/nixos/modules/programs/arp-scan.nix
new file mode 100644
index 000000000000..09775670b973
--- /dev/null
+++ b/nixos/modules/programs/arp-scan.nix
@@ -0,0 +1,26 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.programs.arp-scan;
+in {
+  options = {
+    programs.arp-scan = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to configure a setcap wrapper for arp-scan.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    security.wrappers.arp-scan = {
+      owner = "root";
+      group = "root";
+      capabilities = "cap_net_raw+p";
+      source = lib.getExe pkgs.arp-scan;
+    };
+  };
+}
