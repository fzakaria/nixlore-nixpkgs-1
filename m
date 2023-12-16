From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/opsdroid: init
Date: Sat, 16 Dec 2023 23:55:27 +0000
Message-ID: <274848.patch.1be521226e3c@nixpkgs.nixlore.dev>
In-Reply-To: <274848@nixpkgs.nixlore.dev>
References: <274848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274848/commits/1be521226e3cd19b0004349dfb65cb2d6a171210
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/networking/opsdroid.nix  | 56 +++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 nixos/modules/services/networking/opsdroid.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 76fa899ef7ce..d73edd68f17a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1112,6 +1112,7 @@
   ./services/networking/onedrive.nix
   ./services/networking/openconnect.nix
   ./services/networking/openvpn.nix
+  ./services/networking/opsdroid.nix
   ./services/networking/ostinato.nix
   ./services/networking/owamp.nix
   ./services/networking/pyload.nix
diff --git a/nixos/modules/services/networking/opsdroid.nix b/nixos/modules/services/networking/opsdroid.nix
new file mode 100644
index 000000000000..d2797b05747f
--- /dev/null
+++ b/nixos/modules/services/networking/opsdroid.nix
@@ -0,0 +1,56 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  inherit (lib) mkEnableOption mkPackageOption mkOption;
+  cfg = config.services.opsdroid;
+  yaml = pkgs.formats.yaml { };
+  settingsFile = yaml.generate "opsdroid.yaml" cfg.settings;
+in
+{
+  meta.maintainers = [ lib.maintainers.raitobezarius ];
+  options.services.opsdroid = {
+    enable = mkEnableOption "opsdroid, bot framework";
+    package = mkPackageOption pkgs "opsdroid" { };
+    secretsFile = mkOption {
+      type = types.path;
+      description = ''
+        A file containing multiple environment variable
+        declarations that contains secrets which will
+        be substituted in the YAML configuration file.
+      '';
+    };
+
+    settings = mkOption {
+      type = yaml.type;
+      default = {};
+      description = ''
+        Configuration for the Opsdroid bot framework.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.opsdroid = {
+      description = "opsdroid - a general chat bot framework written in Python";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      preStart = ''
+        umask 0077
+        ${lib.getExe pkgs.envsubst} -i ${settingsFile} -o ''${RUNTIME_DIRECTORY}/config.yml
+      '';
+
+      serviceConfig = {
+        EnvironmentFile = [ cfg.secretsFile ];
+        ExecStart = "${cfg.package}/bin/opsdroid start -f  \${RUNTIME_DIRECTORY}/config.yml";
+        DynamicUser = true;
+        StateDirectory = "opsdroid";
+        RuntimeDirectory = "opsdroid";
+        Restart = "on-failure";
+        RestartSec = "30s";
+      };
+    };
+  };
+}
