From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: init LACT module
Date: Thu, 06 Jun 2024 01:31:23 +0000
Message-ID: <317611.patch.4ddf77da58a5@nixpkgs.nixlore.dev>
In-Reply-To: <317611@nixpkgs.nixlore.dev>
References: <317611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317611/commits/4ddf77da58a590685962447a7c775c08c043b91b
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |  1 +
 nixos/modules/services/hardware/lact.nix | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 nixos/modules/services/hardware/lact.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4c81336fc231..d45afe2edc42 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -567,6 +567,7 @@
   ./services/hardware/irqbalance.nix
   ./services/hardware/joycond.nix
   ./services/hardware/kanata.nix
+  ./services/hardware/lact.nix
   ./services/hardware/lcd.nix
   ./services/hardware/libinput.nix
   ./services/hardware/lirc.nix
diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
new file mode 100644
index 000000000000..71468258e4e4
--- /dev/null
+++ b/nixos/modules/services/hardware/lact.nix
@@ -0,0 +1,22 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.lact;
+in {
+  options = {
+    services.lact.enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Whether to enable the LACT daemon.";
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+    systemd.packages = [ pkgs.lact ];
+    environment.systemPackages = [ pkgs.lact ];
+  };
+
+}
