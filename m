From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] firefly-iii-data-importer: create nixos module to serve the data importer
Date: Thu, 01 Aug 2024 13:10:26 +0000
Message-ID: <331524.patch.781bae5d5d0f@nixpkgs.nixlore.dev>
In-Reply-To: <331524@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524/commits/781bae5d5d0f9f086d66ed590b6ae89e96068d4e
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
---
 .../web-apps/firefly-iii-data-importer.nix    | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/firefly-iii-data-importer.nix

diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
new file mode 100644
index 000000000000..a917a0f95d05
--- /dev/null
+++ b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
@@ -0,0 +1,59 @@
+{ config, lib, pkgs, ... }:
+let
+  cfg = config.services.firefly-iii.data-importer;
+in
+{
+  options.services.firefly-iii.data-importer = {
+    enable = lib.mkEnableOption { description = "Firefly-iii Data importer service"; };
+
+    listenAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "0.0.0.0";
+      description = "Address on which the service should listen.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 9000;
+      description = "Port on which to serve the Mealie service.";
+    };
+
+    settings = lib.mkOption {
+      type = with lib.types; attrsOf anything;
+      default = {};
+      description = ''
+        Configuration of the Firefly-iii Data importer service.
+
+        See [the documentation](https://docs.firefly-iii.org/how-to/data-importer/how-to-configure/) for available options and default values.
+      '';
+      example = {
+        FIREFLY_III_URL = "http://app.url:8000";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.firefly-iii-data-importer = {
+      description = "Firefly-iii Data importer service";
+
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = {
+        STORAGE_PATH = "/var/lib/firefly-iii-data-importer";
+      } // (builtins.mapAttrs (_: val: toString val) cfg.settings);
+
+      serviceConfig.StateDirectory = "firefly-iii-data-importer";
+      serviceConfig.DynamicUser = true;
+      script = ''
+        # Initialize the storage directories
+        cp -r ${pkgs.firefly-iii-data-importer}/storage/* $STORAGE_PATH/
+        chmod -R 770 $STORAGE_PATH/
+        ${lib.getExe pkgs.php83} -S ${cfg.listenAddress}:${builtins.toString cfg.port} -t ${pkgs.firefly-iii-data-importer}/public
+      '';
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ litchipi ];
+}
