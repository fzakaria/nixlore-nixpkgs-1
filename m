From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/nixos-needsreboot: init
Date: Sat, 13 Apr 2024 03:20:59 +0000
Message-ID: <303764.patch.ab78d0e4e131@nixpkgs.nixlore.dev>
In-Reply-To: <303764@nixpkgs.nixlore.dev>
References: <303764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303764/commits/ab78d0e4e131c4ca2096a09d32050f4890fb04d0
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/misc/nixos-needsreboot.nix       | 29 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 nixos/modules/services/misc/nixos-needsreboot.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ef25a7f3e75a..1884ca345f53 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -753,6 +753,7 @@
   ./services/misc/nix-gc.nix
   ./services/misc/nix-optimise.nix
   ./services/misc/nix-ssh-serve.nix
+  ./services/misc/nixos-needsreboot.nix
   ./services/misc/novacomd.nix
   ./services/misc/ntfy-sh.nix
   ./services/misc/nzbget.nix
diff --git a/nixos/modules/services/misc/nixos-needsreboot.nix b/nixos/modules/services/misc/nixos-needsreboot.nix
new file mode 100644
index 000000000000..2258b785f13b
--- /dev/null
+++ b/nixos/modules/services/misc/nixos-needsreboot.nix
@@ -0,0 +1,29 @@
+{ config, lib, pkgs, ... }:
+let
+  cfg = config.services.nixos-needsreboot;
+in
+{
+  options = {
+    services.nixos-needsreboot = {
+      enable = lib.mkEnableOption "nixos-needsreboot, which determines if you need to reboot your NixOS machine";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [{
+      assertion = config.system.autoUpgrade.enable == true;
+      message  = "Please enable 'system.autoUpgrade'.";
+    }];
+
+    systemd.services.nixos-needsreboot = {
+      description = "Determine if you need to reboot your NixOS machine";
+      requires = [ "nixos-upgrade.service" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = lib.getExe pkgs.nixos-needsreboot;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ thefossguy ];
+}
