From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/matrix-zulip-bridge: init
Date: Fri, 02 Feb 2024 06:52:30 +0000
Message-ID: <285705.patch.0157afc324e2@nixpkgs.nixlore.dev>
In-Reply-To: <285705@nixpkgs.nixlore.dev>
References: <285705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285705/commits/0157afc324e2ebb88fe55ab5b9a6fc33f4c2dabb
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bring a very simple and safe down-to-earth module for using the bridge.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/modules/module-list.nix                 |  1 +
 .../services/matrix/matrix-zulip-bridge.nix   | 76 +++++++++++++++++++
 2 files changed, 77 insertions(+)
 create mode 100644 nixos/modules/services/matrix/matrix-zulip-bridge.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0eb88e7874f6..04daff6c38ab 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -634,6 +634,7 @@
   ./services/mail/zeyple.nix
   ./services/matrix/appservice-discord.nix
   ./services/matrix/appservice-irc.nix
+  ./services/matrix/matrix-zulip-bridge.nix
   ./services/matrix/conduit.nix
   ./services/matrix/dendrite.nix
   ./services/matrix/hebbot.nix
diff --git a/nixos/modules/services/matrix/matrix-zulip-bridge.nix b/nixos/modules/services/matrix/matrix-zulip-bridge.nix
new file mode 100644
index 000000000000..710e4eea61c0
--- /dev/null
+++ b/nixos/modules/services/matrix/matrix-zulip-bridge.nix
@@ -0,0 +1,76 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  inherit (lib) mkEnableOption mkPackageOptionMD mkOption;
+  cfg = config.services.matrix-zulip-bridge;
+  yaml = pkgs.formats.yaml { };
+  settingsFile = yaml.generate "matrix-zulip-bridge.yaml" cfg.settings;
+in
+{
+  meta.maintainers = [ lib.maintainers.raitobezarius ];
+  options.services.matrix-zulip-bridge = {
+    enable = mkEnableOption "matrix-zulip-bridge, a puppeteering Matrix<->Zulip bridge";
+    package = mkPackageOptionMD pkgs "matrix-zulip-bridge" { };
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
+        Configuration for the Matrix<->Zulip bridge.
+      '';
+    };
+
+    homeserver = mkOption {
+      type = types.str;
+      description = ''
+        Homeserver which installed the appservice.
+      '';
+    };
+
+    bridgeOwner = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        MXID of the bridge administrator.
+        If none is provided, the first user to talk to the bridge is admin.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.matrix-zulip-bridge = {
+      description = "matrix-zulip-bridge - a puppeteering Matrix<->Zulip bridge";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      preStart = ''
+        umask 0077
+        ${lib.getExe pkgs.envsubst} -i ${settingsFile} -o ''${RUNTIME_DIRECTORY}/config.yml
+      '';
+
+      serviceConfig =
+      let
+        extraArgs = lib.optional (cfg.bridgeOwner != null) "-o ${cfg.bridgeOwner}";
+      in
+      {
+        EnvironmentFile = [ cfg.secretsFile ];
+        ExecStart = "${cfg.package}/bin/matrix-zulip-bridge -c \${RUNTIME_DIRECTORY}/config.yml ${lib.concatStringsSep " " extraArgs} ${cfg.homeserver}";
+        DynamicUser = true;
+        StateDirectory = "matrix-zulip-bridge";
+        RuntimeDirectory = "matrix-zulip-bridge";
+        Restart = "on-failure";
+        RestartSec = "30s";
+      };
+    };
+  };
+}
