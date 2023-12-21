From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos.services.neondb module TODO
Date: Thu, 21 Dec 2023 18:56:31 +0000
Message-ID: <275877.patch.d577a2fdb580@nixpkgs.nixlore.dev>
In-Reply-To: <275877@nixpkgs.nixlore.dev>
References: <275877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275877/commits/d577a2fdb580516c3ae484d6d360e8bab5932ee9
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/databases/neondb.nix | 183 ++++++++++++++++++++
 nixos/tests/all-tests.nix                   |   1 +
 nixos/tests/neondb.nix                      |  70 ++++++++
 4 files changed, 255 insertions(+)
 create mode 100644 nixos/modules/services/databases/neondb.nix
 create mode 100644 nixos/tests/neondb.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ffc2a70a7fe..42c8cbc6cab7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -552,6 +552,7 @@
   ./services/databases/mongodb.nix
   ./services/databases/mysql.nix
   ./services/databases/neo4j.nix
+  ./services/databases/neondb.nix
   ./services/databases/openldap.nix
   ./services/databases/opentsdb.nix
   ./services/databases/pgbouncer.nix
diff --git a/nixos/modules/services/databases/neondb.nix b/nixos/modules/services/databases/neondb.nix
new file mode 100644
index 000000000000..ab8a590ad556
--- /dev/null
+++ b/nixos/modules/services/databases/neondb.nix
@@ -0,0 +1,183 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+with lib; let
+  cfg = config.services.neondb;
+  settingsFormat = pkgs.formats.toml {};
+  argumentsFormat = pkgs.formats.shellArgs {disablePrefix = "disable-";};
+  pageserverOpts = {config, ...}: {
+    options = let
+      name = config._module.args.name;
+    in {
+      settings = mkOption {
+        description = ''
+          Pageserver settings, converted and passed as TOML config file.
+          Overriden by `configFile`.
+
+          For available params, see: <https://github.com/neondatabase/neon/blob/master/docs/settings.md>
+        '';
+        type = types.submodule {
+          freeformType = settingsFormat.type;
+        };
+      };
+      configFile = mkOption {
+        description = ''
+          Pageserver config file.
+          Overrides any values set using `settings`.
+        '';
+        type = types.path;
+        default =
+          settingsFormat.generate
+          "pageserver-${name}.toml"
+          config.settings;
+        defaultText = literalMD "TOML file generated from {option}`services.neondb.pageservers.<pageserver>.settings`";
+      };
+    };
+  };
+  safekeeperOpts = {...}: {
+    options = {
+      settings = mkOption {
+        description = ''
+          Safekeeper settings, passed as arguments
+        '';
+        type = types.submodule {
+          freeformType = argumentsFormat.type;
+        };
+      };
+    };
+  };
+  generatePageserverUnit = name: pageserver:
+    let
+      identityFile = settingsFormat.generate "identity-${name}.toml" {
+        id = pageserver.settings.id;
+      };
+    in {
+      name = "neondb-pageserver@${name}";
+      value = {
+        wantedBy = ["multi-user.target"];
+        serviceConfig = {
+          ExecStartPre = [
+            "${pkgs.coreutils}/bin/ln -sf ${pageserver.configFile} ./pageserver.toml"
+            "${pkgs.coreutils}/bin/ln -sf ${identityFile} ./identity.toml"
+          ];
+        };
+        overrideStrategy = "asDropin";
+      };
+    };
+  generateSafekeeperUnit = name: safekeeper: {
+    name = "neondb-safekeeper@${name}";
+    value = {
+      wantedBy = ["multi-user.target"];
+      serviceConfig = {
+        ExecStart = ''
+          ${cfg.package}/bin/safekeeper -D . \
+            ${argumentsFormat.generateSystemd safekeeper.settings}
+        '';
+      };
+      overrideStrategy = "asDropin";
+    };
+  };
+in {
+  options.services.neondb = {
+    dataDir = mkOption {
+      description = ''
+        Default parent directory for all neondb components.
+      '';
+      type = types.path;
+      default = "/var/lib/neondb";
+    };
+    pageservers = mkOption {
+      description = "Neondb pageservers.";
+      default = {};
+      type = with types; attrsOf (submodule pageserverOpts);
+    };
+    safekeepers = mkOption {
+      description = "Neondb safekeepers.";
+      default = {};
+      type = with types; attrsOf (submodule safekeeperOpts);
+    };
+    storageController = {
+      enable = mkEnableOption "NeonDB Storage Controller";
+      settings = mkOption {
+        description = ''
+          Storage controller settings, passed as CLI arguments.
+        '';
+        type = types.submodule {
+          freeformType = argumentsFormat.type;
+        };
+        default = {};
+      };
+    };
+    package = mkPackageOption pkgs "neondb" {};
+    storageBrokerListenAddr = mkOption {
+      description = "Listen address for the storage broker.";
+      type = types.str;
+      default = "127.0.0.1:50051";
+    };
+  };
+  config = mkIf (cfg.pageservers != {} || cfg.safekeepers != {} || cfg.storageController.enable) {
+    systemd.services =
+      {
+        "neondb-pageserver@" = {
+          description = "NeonDB Pageserver %I";
+          after = ["network.target"];
+          serviceConfig = {
+            ExecStart = "${cfg.package}/bin/pageserver -D .";
+            StateDirectory = "neondb/pageserver/%i";
+            WorkingDirectory = "/var/lib/neondb/pageserver/%i";
+            DynamicUser = true;
+            Restart = "on-failure";
+            RestartSec = 5;
+          };
+        };
+        "neondb-safekeeper@" = {
+          description = "NeonDB Safekeeper %I";
+          after = ["network.target"];
+          serviceConfig = {
+            StateDirectory = "neondb/safekeeper/%i";
+            WorkingDirectory = "/var/lib/neondb/safekeeper/%i";
+            DynamicUser = true;
+            Restart = "on-failure";
+            RestartSec = 5;
+          };
+        };
+        "neondb-storage-broker" = {
+          description = "NeonDB Storage Broker";
+          after = ["network.target"];
+          wantedBy = ["multi-user.target"];
+          serviceConfig = {
+            ExecStart = "${cfg.package}/bin/storage_broker --listen-addr ${cfg.storageBrokerListenAddr}";
+            StateDirectory = "neondb/storage-broker";
+            WorkingDirectory = "/var/lib/neondb/storage-broker";
+            DynamicUser = true;
+            Restart = "on-failure";
+            RestartSec = 5;
+          };
+        };
+      }
+      // (mapAttrs' generatePageserverUnit cfg.pageservers)
+      // (mapAttrs' generateSafekeeperUnit cfg.safekeepers)
+      // optionalAttrs cfg.storageController.enable {
+        "neondb-storage-controller" = {
+          description = "NeonDB Storage Controller";
+          after = ["network.target" "postgresql.service"];
+          requires = ["postgresql.service"];
+          wantedBy = ["multi-user.target"];
+          serviceConfig = {
+            ExecStart = ''
+              ${cfg.package}/bin/storage_controller \
+                ${argumentsFormat.generateSystemd cfg.storageController.settings}
+            '';
+            StateDirectory = "neondb/storage-controller";
+            WorkingDirectory = "/var/lib/neondb/storage-controller";
+            DynamicUser = true;
+            Restart = "on-failure";
+            RestartSec = 5;
+          };
+        };
+      };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a5752e5fd0aa..49571b3aadbe 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1132,6 +1132,7 @@ in
   nebula.connectivity = runTest ./nebula/connectivity.nix;
   nebula.reload = runTest ./nebula/reload.nix;
   neo4j = runTest ./neo4j.nix;
+  neondb = handleTest ./neondb.nix { };
   netbird = runTest ./netbird.nix;
   netbox-upgrade = runTest ./web-apps/netbox-upgrade.nix;
   netbox_4_4 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_4_4; };
diff --git a/nixos/tests/neondb.nix b/nixos/tests/neondb.nix
new file mode 100644
index 000000000000..661090c78b3f
--- /dev/null
+++ b/nixos/tests/neondb.nix
@@ -0,0 +1,70 @@
+import ./make-test-python.nix ({pkgs, lib, ...}: {
+  name = "neondb";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [lach];
+  };
+
+  nodes.machine = {pkgs, ...}: {
+    services.postgresql = {
+      enable = true;
+      enableTCPIP = true;
+      ensureDatabases = ["neondb"];
+      ensureUsers = [{
+        name = "neondb";
+        ensureDBOwnership = true;
+      }];
+      authentication = ''
+        hostssl neondb neondb 127.0.0.1/32 trust
+      '';
+      settings = {
+        ssl = true;
+        ssl_cert_file = "/var/lib/postgresql/server.crt";
+        ssl_key_file = "/var/lib/postgresql/server.key";
+      };
+    };
+    systemd.services.postgresql.preStart = lib.mkBefore ''
+      if [ ! -f /var/lib/postgresql/server.key ]; then
+        ${pkgs.openssl}/bin/openssl req -new -x509 -days 365 -nodes \
+          -out /var/lib/postgresql/server.crt \
+          -keyout /var/lib/postgresql/server.key \
+          -subj "/CN=localhost"
+        chmod 600 /var/lib/postgresql/server.key
+      fi
+    '';
+
+    services.neondb = {
+      storageController = {
+        enable = true;
+        settings = {
+          listen = "127.0.0.1:1234";
+          dev = true;
+          database-url = "postgresql://neondb@127.0.0.1/neondb";
+        };
+      };
+      pageservers.test.settings = {
+        id = 1;
+        control_plane_api = "http://127.0.0.1:1234/upcall/v1";
+        remote_storage = {
+          local_path = "/var/lib/neondb/pageserver/test/remote_storage";
+        };
+      };
+      safekeepers.test.settings = {
+        id = 1;
+        listen-pg = "127.0.0.1:5454";
+        listen-http = "127.0.0.1:7676";
+      };
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("postgresql")
+    machine.wait_for_unit("neondb-storage-broker")
+    machine.wait_for_unit("neondb-storage-controller")
+    machine.wait_for_unit("neondb-pageserver@test")
+    machine.wait_for_unit("neondb-safekeeper@test")
+
+    machine.succeed("curl -sf http://127.0.0.1:1234/status")
+    machine.succeed("curl -sf http://127.0.0.1:9898/v1/status")
+    machine.succeed("curl -sf http://127.0.0.1:7676/v1/status")
+  '';
+})
