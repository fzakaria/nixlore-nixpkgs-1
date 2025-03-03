From: "Brian May" <brian@linuxpenguins.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] openbao: add module and tests
Date: Mon, 03 Mar 2025 23:53:56 +0000
Message-ID: <386878.patch.890e2b0d634c@nixpkgs.nixlore.dev>
In-Reply-To: <386878@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878/commits/890e2b0d634c4662612cd9ee1fb21893b0e34dd9
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #386848
---
 describe                                    |   1 +
 nixos/modules/misc/ids.nix                  |   4 +-
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/security/openbao.nix | 261 ++++++++++++++++++++
 nixos/tests/all-tests.nix                   |   9 +
 nixos/tests/openbao-dev.nix                 |  39 +++
 nixos/tests/openbao-postgresql.nix          |  73 ++++++
 nixos/tests/openbao.nix                     |  26 ++
 pkgs/by-name/op/openbao/package.nix         |   3 +-
 9 files changed, 414 insertions(+), 3 deletions(-)
 create mode 100644 describe
 create mode 100644 nixos/modules/services/security/openbao.nix
 create mode 100644 nixos/tests/openbao-dev.nix
 create mode 100644 nixos/tests/openbao-postgresql.nix
 create mode 100644 nixos/tests/openbao.nix

diff --git a/describe b/describe
new file mode 100644
index 000000000000..4160c05ac2ce
--- /dev/null
+++ b/describe
@@ -0,0 +1 @@
+openbao: add module and tests
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index fcdffc520967..3246d76c017e 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -155,7 +155,7 @@ in
       #btsync = 113; # unused
       #minecraft = 114; #dynamically allocated as of 2021-09-03
       vault = 115;
-      # rippled = 116; #dynamically allocated as of 2021-09-18
+      openbao = 116;
       murmur = 117;
       foundationdb = 118;
       newrelic = 119;
@@ -495,7 +495,7 @@ in
       #btsync = 113; # unused
       #minecraft = 114; # unused
       vault = 115;
-      #ripped = 116; # unused
+      openbao = 116;
       murmur = 117;
       foundationdb = 118;
       newrelic = 119;
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 19f53a175c2c..7c050d2dbedf 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1407,6 +1407,7 @@
   ./services/security/torify.nix
   ./services/security/torsocks.nix
   ./services/security/usbguard.nix
+  ./services/security/openbao.nix
   ./services/security/vault.nix
   ./services/security/vault-agent.nix
   ./services/security/vaultwarden/default.nix
diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
new file mode 100644
index 000000000000..b8bc212c8332
--- /dev/null
+++ b/nixos/modules/services/security/openbao.nix
@@ -0,0 +1,261 @@
+{
+  config,
+  lib,
+  options,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.openbao;
+  opt = options.services.openbao;
+
+  configFile = pkgs.writeText "openbao.hcl" ''
+    # openbao in dev mode will refuse to start if its configuration sets listener
+    ${lib.optionalString (!cfg.dev) ''
+      listener "tcp" {
+        address = "${cfg.address}"
+        ${
+          if (cfg.tlsCertFile == null || cfg.tlsKeyFile == null) then
+            ''
+              tls_disable = "true"
+            ''
+          else
+            ''
+              tls_cert_file = "${cfg.tlsCertFile}"
+              tls_key_file = "${cfg.tlsKeyFile}"
+            ''
+        }
+        ${cfg.listenerExtraConfig}
+      }
+    ''}
+    storage "${cfg.storageBackend}" {
+      ${lib.optionalString (cfg.storagePath != null) ''path = "${cfg.storagePath}"''}
+      ${lib.optionalString (cfg.storageConfig != null) cfg.storageConfig}
+    }
+    ${lib.optionalString (cfg.telemetryConfig != "") ''
+      telemetry {
+        ${cfg.telemetryConfig}
+      }
+    ''}
+    ${cfg.extraConfig}
+  '';
+
+  allConfigPaths = [ configFile ] ++ cfg.extraSettingsPaths;
+  configOptions = lib.escapeShellArgs (
+    lib.optional cfg.dev "-dev"
+    ++ lib.optional (cfg.dev && cfg.devRootTokenID != null) "-dev-root-token-id=${cfg.devRootTokenID}"
+    ++ (lib.concatMap (p: [
+      "-config"
+      p
+    ]) allConfigPaths)
+  );
+
+in
+
+{
+  options = {
+    services.openbao = {
+      enable = lib.mkEnableOption "OpenBao daemon";
+
+      package = lib.mkPackageOption pkgs "openbao" { };
+
+      dev = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          In this mode, OpenBao runs in-memory and starts unsealed. This option is not meant production but for development and testing i.e. for nixos tests.
+        '';
+      };
+
+      devRootTokenID = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = ''
+          Initial root token. This only applies when {option}`services.openbao.dev` is true
+        '';
+      };
+
+      address = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1:8200";
+        description = "The name of the ip interface to listen to";
+      };
+
+      tlsCertFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "/path/to/your/cert.pem";
+        description = "TLS certificate file. TLS will be disabled unless this option is set";
+      };
+
+      tlsKeyFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "/path/to/your/key.pem";
+        description = "TLS private key file. TLS will be disabled unless this option is set";
+      };
+
+      listenerExtraConfig = lib.mkOption {
+        type = lib.types.lines;
+        default = ''
+          tls_min_version = "tls12"
+        '';
+        description = "Extra text appended to the listener section.";
+      };
+
+      storageBackend = lib.mkOption {
+        type = lib.types.enum [
+          "inmem"
+          "file"
+          "consul"
+          "zookeeper"
+          "s3"
+          "azure"
+          "dynamodb"
+          "etcd"
+          "mssql"
+          "mysql"
+          "postgresql"
+          "swift"
+          "gcs"
+          "raft"
+        ];
+        default = "inmem";
+        description = "The name of the type of storage backend";
+      };
+
+      storagePath = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default =
+          if cfg.storageBackend == "file" || cfg.storageBackend == "raft" then "/var/lib/openbao" else null;
+        defaultText = lib.literalExpression ''
+          if config.${opt.storageBackend} == "file" || cfg.storageBackend == "raft"
+          then "/var/lib/openbao"
+          else null
+        '';
+        description = "Data directory for file backend";
+      };
+
+      storageConfig = lib.mkOption {
+        type = lib.types.nullOr lib.types.lines;
+        default = null;
+        description = ''
+          HCL configuration to insert in the storageBackend section.
+
+          Confidential values should not be specified here because this option's
+          value is written to the Nix store, which is publicly readable.
+          Provide credentials and such in a separate file using
+          [](#opt-services.openbao.extraSettingsPaths).
+        '';
+      };
+
+      telemetryConfig = lib.mkOption {
+        type = lib.types.lines;
+        default = "";
+        description = "Telemetry configuration";
+      };
+
+      extraConfig = lib.mkOption {
+        type = lib.types.lines;
+        default = "";
+        description = "Extra text appended to {file}`openbao.hcl`.";
+      };
+
+      extraSettingsPaths = lib.mkOption {
+        type = lib.types.listOf lib.types.path;
+        default = [ ];
+        description = ''
+          Configuration files to load besides the immutable one defined by the NixOS module.
+          This can be used to avoid putting credentials in the Nix store, which can be read by any user.
+
+          Each path can point to a JSON- or HCL-formatted file, or a directory
+          to be scanned for files with `.hcl` or
+          `.json` extensions.
+
+          To upload the confidential file with NixOps, use for example:
+
+          ```
+          # https://releases.nixos.org/nixops/latest/manual/manual.html#opt-deployment.keys
+          deployment.keys."openbao.hcl" = let db = import ./db-credentials.nix; in {
+            text = ${"''"}
+              storage "postgresql" {
+                connection_url = "postgres://''${db.username}:''${db.password}@host.example.com/exampledb?sslmode=verify-ca"
+              }
+            ${"''"};
+            user = "openbao";
+          };
+          services.openbao.extraSettingsPaths = ["/run/keys/openbao.hcl"];
+          services.openbao.storageBackend = "postgresql";
+          users.users.openbao.extraGroups = ["keys"];
+          ```
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.storageBackend == "inmem" -> (cfg.storagePath == null && cfg.storageConfig == null);
+        message = ''The "inmem" storage expects no services.openbao.storagePath nor services.openbao.storageConfig'';
+      }
+      {
+        assertion = (
+          (cfg.storageBackend == "file" -> (cfg.storagePath != null && cfg.storageConfig == null))
+          && (cfg.storagePath != null -> (cfg.storageBackend == "file" || cfg.storageBackend == "raft"))
+        );
+        message = ''You must set services.openbao.storagePath only when using the "file" or "raft" backend'';
+      }
+    ];
+
+    users.users.openbao = {
+      name = "openbao";
+      group = "openbao";
+      uid = config.ids.uids.openbao;
+      description = "OpenBao daemon user";
+    };
+    users.groups.openbao.gid = config.ids.gids.openbao;
+
+    systemd.tmpfiles.rules = lib.optional (
+      cfg.storagePath != null
+    ) "d '${cfg.storagePath}' 0700 openbao openbao - -";
+
+    systemd.services.openbao = {
+      description = "OpenBao server daemon";
+
+      wantedBy = [ "multi-user.target" ];
+      after =
+        [
+          "network.target"
+        ]
+        ++ lib.optional (config.services.consul.enable && cfg.storageBackend == "consul") "consul.service";
+
+      restartIfChanged = false; # do not restart on "nixos-rebuild switch". It would seal the storage and disrupt the clients.
+
+      startLimitIntervalSec = 60;
+      startLimitBurst = 3;
+      serviceConfig = {
+        User = "openbao";
+        Group = "openbao";
+        ExecStart = "${cfg.package}/bin/bao server ${configOptions}";
+        ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
+        StateDirectory = "openbao";
+        # In `dev` mode openbao will put its token here
+        Environment = lib.optional (cfg.dev) "HOME=/var/lib/openbao";
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProtectSystem = "full";
+        ProtectHome = "read-only";
+        AmbientCapabilities = "cap_ipc_lock";
+        NoNewPrivileges = true;
+        LimitCORE = 0;
+        KillSignal = "SIGINT";
+        TimeoutStopSec = "30s";
+        Restart = "on-failure";
+      };
+
+      unitConfig.RequiresMountsFor = lib.optional (cfg.storagePath != null) cfg.storagePath;
+    };
+  };
+
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a9b33559d1c7..e3685802d384 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -824,6 +824,15 @@ in {
   ollama-rocm = runTestOn ["x86_64-linux" "aarch64-linux"] ./ollama-rocm.nix;
   ombi = handleTest ./ombi.nix {};
   openarena = handleTest ./openarena.nix {};
+  openbao = runTest {
+    imports = [ ./openbao.nix ];
+  };
+  openbao-dev = runTest {
+    imports = [ ./openbao-dev.nix ];
+  };
+  openbao-postgresql = runTest {
+    imports = [./openbao-postgresql.nix ];
+  };
   openldap = handleTest ./openldap.nix {};
   opensearch = discoverTests (import ./opensearch.nix);
   openresty-lua = handleTest ./openresty-lua.nix {};
diff --git a/nixos/tests/openbao-dev.nix b/nixos/tests/openbao-dev.nix
new file mode 100644
index 000000000000..74fc266d8b90
--- /dev/null
+++ b/nixos/tests/openbao-dev.nix
@@ -0,0 +1,39 @@
+{ pkgs, ... }:
+{
+  name = "openbao-dev";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [
+      brianmay
+    ];
+  };
+  nodes.machine =
+    { pkgs, config, ... }:
+    {
+      environment.systemPackages = [ pkgs.openbao ];
+      environment.variables.VAULT_ADDR = "http://127.0.0.1:8200";
+      environment.variables.VAULT_TOKEN = "phony-secret";
+
+      services.openbao = {
+        enable = true;
+        dev = true;
+        devRootTokenID = config.environment.variables.VAULT_TOKEN;
+      };
+    };
+
+  testScript = ''
+    import json
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("openbao.service")
+    machine.wait_for_open_port(8200)
+    out = machine.succeed("bao status -format=json")
+    print(out)
+    status = json.loads(out)
+    assert status.get("initialized") == True
+    machine.succeed("bao kv put secret/foo bar=baz")
+    out = machine.succeed("bao kv get -format=json secret/foo")
+    print(out)
+    status = json.loads(out)
+    assert status.get("data", {}).get("data", {}).get("bar") == "baz"
+  '';
+}
diff --git a/nixos/tests/openbao-postgresql.nix b/nixos/tests/openbao-postgresql.nix
new file mode 100644
index 000000000000..d9c63f9c78af
--- /dev/null
+++ b/nixos/tests/openbao-postgresql.nix
@@ -0,0 +1,73 @@
+/*
+  This test checks that
+   - multiple config files can be loaded
+   - the storage backend can be in a file outside the nix store
+     as is required for security (required because while confidentiality is
+     always covered, availability isn't)
+   - the postgres integration works
+*/
+{ pkgs, ... }:
+{
+  name = "openbao-postgresql";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ brianmay ];
+  };
+  nodes.machine =
+    { lib, pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.openbao ];
+      environment.variables.VAULT_ADDR = "http://127.0.0.1:8200";
+      services.openbao.enable = true;
+      services.openbao.extraSettingsPaths = [ "/run/openbao.hcl" ];
+
+      systemd.services.openbao = {
+        after = [
+          "postgresql.service"
+        ];
+        # Try for about 10 minutes rather than the default of 5 attempts.
+        serviceConfig.RestartSec = 1;
+        serviceConfig.StartLimitBurst = 600;
+      };
+      # systemd.services.openbao.unitConfig.RequiresMountsFor = "/run/keys/";
+
+      services.postgresql.enable = true;
+      services.postgresql.initialScript = pkgs.writeText "init.psql" ''
+        CREATE USER openbaouser WITH ENCRYPTED PASSWORD 'thisisthepass';
+        GRANT CONNECT ON DATABASE postgres TO openbaouser;
+
+        -- https://www.openbaoproject.io/docs/configuration/storage/postgresql
+        CREATE TABLE openbao_kv_store (
+          parent_path TEXT COLLATE "C" NOT NULL,
+          path        TEXT COLLATE "C",
+          key         TEXT COLLATE "C",
+          value       BYTEA,
+          CONSTRAINT pkey PRIMARY KEY (path, key)
+        );
+        CREATE INDEX parent_path_idx ON openbao_kv_store (parent_path);
+        ALTER TABLE openbao_kv_store OWNER TO openbaouser;
+
+        GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO openbaouser;
+        GRANT CREATE ON SCHEMA public TO openbaouser;
+      '';
+    };
+
+  testScript = ''
+    secretConfig = """
+        storage "postgresql" {
+          connection_url = "postgres://openbaouser:thisisthepass@localhost/postgres?sslmode=disable"
+        }
+        """
+
+    start_all()
+
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("cat >/root/openbao.hcl <<EOF\n%s\nEOF\n" % secretConfig)
+    machine.succeed(
+        "install --owner openbao --mode 0400 /root/openbao.hcl /run/openbao.hcl; rm /root/openbao.hcl"
+    )
+    machine.wait_for_unit("openbao.service")
+    machine.wait_for_open_port(8200)
+    machine.succeed("bao operator init")
+    machine.succeed("bao status || test $? -eq 2")
+  '';
+}
diff --git a/nixos/tests/openbao.nix b/nixos/tests/openbao.nix
new file mode 100644
index 000000000000..3c5fd141945e
--- /dev/null
+++ b/nixos/tests/openbao.nix
@@ -0,0 +1,26 @@
+{ pkgs, ... }:
+{
+  name = "openbao";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ brianmay ];
+  };
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.openbao ];
+      environment.variables.VAULT_ADDR = "http://127.0.0.1:8200";
+      services.openbao.enable = true;
+    };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("openbao.service")
+    machine.wait_for_open_port(8200)
+    machine.succeed("bao operator init")
+    # openbao now returns exit code 2 for sealed openbaos
+    machine.fail("bao status")
+    machine.succeed("bao status || test $? -eq 2")
+  '';
+}
diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
index d18cb99e0617..377d929fed0d 100644
--- a/pkgs/by-name/op/openbao/package.nix
+++ b/pkgs/by-name/op/openbao/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   testers,
   openbao,
+  nixosTests,
 }:
 buildGoModule rec {
   pname = "openbao";
@@ -41,7 +42,7 @@ buildGoModule rec {
   # TODO: Enable the NixOS tests after adding OpenBao as a NixOS service in an upcoming PR and
   # adding NixOS tests
   #
-  # passthru.tests = { inherit (nixosTests) vault vault-postgresql vault-dev vault-agent; };
+  passthru.tests = { inherit (nixosTests) openbao openbao-postgresql openbao-dev; };
 
   passthru.tests.version = testers.testVersion {
     package = openbao;
