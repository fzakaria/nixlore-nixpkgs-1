From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nextcloud-whiteboard-server: init
Date: Wed, 18 Sep 2024 11:22:21 +0000
Message-ID: <342773.patch.345a761d1322@nixpkgs.nixlore.dev>
In-Reply-To: <342773@nixpkgs.nixlore.dev>
References: <342773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342773/commits/345a761d1322b70dff4f9cc0fdc6d6ed2ce72032
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../web-apps/nextcloud-whiteboard-server.nix  | 72 +++++++++++++++++++
 2 files changed, 73 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c00e31742f8f..e84580f8f0f1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1471,6 +1471,7 @@
   ./services/web-apps/netbox.nix
   ./services/web-apps/nextcloud.nix
   ./services/web-apps/nextcloud-notify_push.nix
+  ./services/web-apps/nextcloud-whiteboard-server.nix
   ./services/web-apps/nextjs-ollama-llm-ui.nix
   ./services/web-apps/nexus.nix
   ./services/web-apps/nifi.nix
diff --git a/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix b/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix
new file mode 100644
index 000000000000..ff95f54506f5
--- /dev/null
+++ b/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix
@@ -0,0 +1,72 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+
+  inherit (lib)
+    mkIf
+    mkEnableOption
+    mkOption
+    types
+    literalExpression
+    ;
+  cfg = config.services.nextcloud-whiteboard-server;
+
+in
+{
+  options.services.nextcloud-whiteboard-server = {
+
+    enable = mkEnableOption "Nextcloud backend server for the Whiteboard app";
+
+    settings = mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      description = ''
+        Settings to configure backend server. Especially the Nextcloud host
+        url has to be set. The required environment variable `JWT_SECRET_KEY`
+        should be set via the secrets option.
+      '';
+      example = literalExpression ''
+        {
+          NEXTCLOUD_URL = "https://nextcloud.example.org";
+        }
+      '';
+    };
+
+    secrets = lib.mkOption {
+      type = with types; listOf str;
+      description = ''
+        A list of files containing the various secrets. Should be in the
+        format expected by systemd's `EnvironmentFile` directory.
+      '';
+      default = [ ];
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.services.nextcloud-whiteboard-server = {
+      description = "Nextcloud backend server for the Whiteboard app";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      environment = cfg.settings;
+      serviceConfig = {
+        ExecStart = "${lib.getExe pkgs.nextcloud-whiteboard-server}";
+        WorkingDirectory = "%S/whiteboard";
+        StateDirectory = "whiteboard";
+        EnvironmentFile = [ cfg.secrets ];
+        DynamicUser = true;
+      };
+    };
+
+  };
+
+  meta.maintainers = with lib.maintainers; [ onny ];
+
+}
