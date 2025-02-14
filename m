From: "Daniel Fitzpatrick" <crinklywrappr@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add service config for hayabusa
Date: Fri, 14 Feb 2025 07:43:55 +0000
Message-ID: <381971.patch.234c305f0f9d@nixpkgs.nixlore.dev>
In-Reply-To: <381971@nixpkgs.nixlore.dev>
References: <381971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381971/commits/234c305f0f9db51aea45dc5826a51e7eaaef194e
X-GitHub-Login: crinklywrappr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/hayabusa.nix | 50 ++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 nixos/modules/services/misc/hayabusa.nix

diff --git a/nixos/modules/services/misc/hayabusa.nix b/nixos/modules/services/misc/hayabusa.nix
new file mode 100644
index 000000000000..224ca1ea482c
--- /dev/null
+++ b/nixos/modules/services/misc/hayabusa.nix
@@ -0,0 +1,50 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+
+let
+  cfg = config.services.hayabusa;
+
+in
+{
+  meta.maintainers = with maintainers; [ crinklywrappr ];
+
+  options.services.hayabusa = {
+    enable = mkEnableOption "Hayabusa, a configurable sysfetch that uses a daemon to cache sysinfo and run fast!";
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.hayabusa;
+      description = "The package to use for hayabusa";
+    };
+
+    flags = mkOption {
+      type = types.str;
+      default = "-d";
+      description = "Flags for the hayabusa daemon";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    systemd = {
+      services.hayabusa = {
+        description = "the hayabusa daemon";
+        after = [ "network.target" ];
+        wants = [ "network-online.target" ];
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          Restart = "always";
+          Type = "simple";
+          ExecStart = "${cfg.package}/bin/hayabusa ${cfg.flags}";
+        };
+      };
+    };
+  };
+
+}
