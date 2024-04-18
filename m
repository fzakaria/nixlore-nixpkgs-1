From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/grist-core: init
Date: Thu, 18 Apr 2024 09:21:31 +0000
Message-ID: <305019.patch.f92f2e3aa84b@nixpkgs.nixlore.dev>
In-Reply-To: <305019@nixpkgs.nixlore.dev>
References: <305019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305019/commits/f92f2e3aa84b17bac70e106d4b0f46d5b0f8fe4a
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/grist-core.nix  | 146 ++++++++++++++++++
 2 files changed, 147 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/grist-core.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 111b5c129cb3..321870a16da3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1349,6 +1349,7 @@
   ./services/web-apps/gerrit.nix
   ./services/web-apps/gotify-server.nix
   ./services/web-apps/gotosocial.nix
+  ./services/web-apps/grist-core.nix
   ./services/web-apps/grocy.nix
   ./services/web-apps/pixelfed.nix
   ./services/web-apps/guacamole-client.nix
diff --git a/nixos/modules/services/web-apps/grist-core.nix b/nixos/modules/services/web-apps/grist-core.nix
new file mode 100644
index 000000000000..63b4974b6594
--- /dev/null
+++ b/nixos/modules/services/web-apps/grist-core.nix
@@ -0,0 +1,146 @@
+{ config, lib, pkgs, ... }:
+
+let
+  inherit (lib)
+    literalExpression
+    types
+    mkOption
+    mkDefault
+    mkPackageOption
+    mkEnableOption
+    mkIf
+    ;
+
+  cfg = config.services.grist-core;
+
+
+in
+{
+  meta.maintainers = with lib.maintainers; [ soyouzpanda ];
+
+  options.services.grist-core = {
+    package = mkPackageOption pkgs "grist-core" { };
+    enable = mkEnableOption "Grist core";
+
+    user = mkOption {
+      type = types.str;
+      default = "grist-core";
+      description = "User account under which grist-core runs.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "grist-core";
+      description = "Group under which grist-core runs.";
+    };
+
+    pythonEnv = mkOption {
+      internal = true;
+      type = types.package;
+      default = pkgs.grist-core.pythonEnv;
+      example = literalExpression ''
+        pkgs.python3.withPackages (ps: with ps; [
+          astroid
+          asttokens
+          chardet
+          et-xmlfile
+          executing
+          friendly-traceback
+          iso8601
+          lazy-object-proxy
+          openpyxl
+          phonenumbers
+          pure-eval
+          python-dateutil
+          roman
+          six
+          sortedcontainers
+          stack-data
+          typing-extensions
+          unittest-xml-reporting
+          wrapt
+        ]);
+      '';
+    };
+
+    settings = mkOption {
+      type = with types; attrsOf str;
+      default = { };
+      example = {
+        GRIST_DEFAULT_EMAIL = "example@example.com";
+      };
+      description = ''
+        Environment variables used for Grist.
+        See [](https://github.com/gristlabs/grist-core/tree/v1.1.13?tab=readme-ov-file#environment-variables)
+        for available environment variables.
+      '';
+    };
+
+    environmentFile = mkOption {
+      type = with types; nullOr path;
+      default = null;
+      description = ''
+        Environment file for secrets.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.grist-core.settings = {
+      GRIST_DATA_DIR = mkDefault "/var/lib/grist-core/docs";
+      GRIST_INST_DIR = mkDefault "/var/lib/grist-core";
+      GRIST_USER_ROOT = mkDefault "/var/lib/grist-core";
+      TYPEORM_DATABASE = mkDefault "/var/lib/grist-core/db.sqlite";
+      # We only support gVisor as a method of sandboxing for now.
+      # If you are interested in a different method of sandboxing, feel free
+      # to contribute to it.
+      GRIST_SANDBOX_FLAVOR = "gvisor";
+    };
+
+    systemd.services.grist-core = {
+      description = "Grist Core";
+
+      wantedBy = [ "multi-user.target" ];
+      after = [ "postgresql.service" "network.target" ];
+      path = [
+        pkgs.gvisor
+        cfg.pythonEnv
+      ];
+
+      serviceConfig = {
+        RuntimeDirectory = "grist-core";
+        StateDirectory = "grist-core";
+        Restart = "always";
+        ExecStart = "${pkgs.nodejs}/bin/node ${pkgs.grist-core}/_build/stubs/app/server/server.js";
+        DynamicUser = true;
+
+        Type = "exec";
+        ProtectHome = true;
+        ProtectSystem = "strict";
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        NoNewPrivileges = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        PrivateMounts = true;
+
+        EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
+      };
+
+      environment = cfg.settings // {
+        NODE_PATH = "${pkgs.grist-core}/_build:${pkgs.grist-core}/_build/stubs:${pkgs.grist-core}/_build/ext";
+        GVISOR_FLAGS = "--rootless";
+        GVISOR_AVAILABLE = "1";
+      };
+    };
+  };
+}
+
+
