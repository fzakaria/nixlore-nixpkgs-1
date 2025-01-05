From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rauthy: init
Date: Sun, 05 Jan 2025 09:30:58 +0000
Message-ID: <371091.patch.00be00246b38@nixpkgs.nixlore.dev>
In-Reply-To: <371091@nixpkgs.nixlore.dev>
References: <371091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371091/commits/00be00246b3823fa49656f616e369cf22fdafc7a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/security/rauthy.nix | 134 +++++++++++++++++++++
 nixos/tests/all-tests.nix                  |   1 +
 nixos/tests/rauthy.nix                     |  77 ++++++++++++
 4 files changed, 213 insertions(+)
 create mode 100644 nixos/modules/services/security/rauthy.nix
 create mode 100644 nixos/tests/rauthy.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ebc7a65058b3..dc1de41791d5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1468,6 +1468,7 @@
   ./services/security/pass-secret-service.nix
   ./services/security/physlock.nix
   ./services/security/pocket-id.nix
+  ./services/security/rauthy.nix
   ./services/security/shibboleth-sp.nix
   ./services/security/sks.nix
   ./services/security/sshguard.nix
diff --git a/nixos/modules/services/security/rauthy.nix b/nixos/modules/services/security/rauthy.nix
new file mode 100644
index 000000000000..d57839993598
--- /dev/null
+++ b/nixos/modules/services/security/rauthy.nix
@@ -0,0 +1,134 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+let
+  cfg = config.services.rauthy;
+  settingsFormat = pkgs.formats.toml { };
+  finalSettingsFile = "/var/lib/rauthy/config.toml";
+in
+{
+  meta.maintainers = with lib.maintainers; [
+    gepbird
+  ];
+
+  options.services.rauthy = {
+    enable = lib.mkEnableOption "Rauthy";
+
+    package = lib.mkPackageOption pkgs "rauthy" { };
+
+    settings = lib.mkOption {
+      type = settingsFormat.type;
+      default = { };
+      example = {
+        server = {
+          proxy_mode = true;
+          secret_api = {
+            _secret_path = "/run/secrets/rauthy/server_secret_api";
+          };
+        };
+      };
+      description = ''
+        TOML configuration options that will be writtern to config.toml
+        See https://sebadob.github.io/rauthy/config/config.html.
+
+        Settings containing secret data should be set to an
+        attribute set with this format: `{ _secret_path = "/path/to/secret"; }`.
+        For example settings `services.rauthy.settings.server.secret_api._secret_path`
+        to a file path containing "SuperSecureSecret1337" will set the
+        `server.secret_api = "SuperSecureSecret1337` TOML option securely.
+
+        Alternatively, you can use a single file with environment variables,
+        see `services.rauthy.environmentFile`.
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/rauthy.cfg";
+      description = ''
+        Environment file to inject e.g. secrets into the configuration.
+      '';
+    };
+
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.rauthy = {
+      description = "rauthy";
+      after = [
+        "postgresql.service"
+      ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+
+        WorkingDirecotry = "/var/lib/rauthy";
+        StateDirectory = "rauthy";
+        StateDirectoryMode = 750;
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+
+        ExecStartPre =
+          let
+            checkSecretPath =
+              _secret_path:
+              lib.throwIf (
+                !lib.isPath _secret_path && !lib.isString _secret_path
+              ) "`_secret_path` must be a string or a path, but got: ${lib.typeOf _secret_path}" _secret_path;
+            renderSettings =
+              data:
+              if lib.isAttrs data then
+                if data ? _secret_path then
+                  checkSecretPath data._secret_path
+                else
+                  lib.mapAttrs (name: renderSettings) data
+              else if lib.isList data then
+                lib.map renderSettings data
+              else
+                data;
+            renderedSettingsFile = settingsFormat.generate "config.toml" (renderSettings cfg.settings);
+
+            findSecretPaths =
+              data:
+              if lib.isAttrs data then
+                if data ? _secret_path then data._secret_path else lib.map findSecretPaths (lib.attrValues data)
+              else if lib.isList data then
+                lib.map findSecretPaths data
+              else
+                [ ];
+            secretPaths = lib.flatten (findSecretPaths cfg.settings);
+
+            makeSecretReplacement = secretPath: ''
+              ${pkgs.replace-secret}/bin/replace-secret ${
+                lib.escapeShellArgs [
+                  secretPath
+                  secretPath
+                  finalSettingsFile
+                ]
+              }
+            '';
+
+            secretReplacements = lib.concatMapStrings makeSecretReplacement secretPaths;
+          in
+          # Use "+" to run as root because the secrets may not be accessible to the dynamic user
+          "+"
+          + pkgs.writeShellScript "rauthy-pre" ''
+            install -m 600 -o $USER ${renderedSettingsFile} ${finalSettingsFile}
+            ${secretReplacements}
+          '';
+        ExecStart = pkgs.writeShellScript "rauthy-start" ''
+          cd /var/lib/rauthy
+          ${cfg.package}/bin/rauthy
+        '';
+
+        User = "rauthy";
+        DynamicUser = true;
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 526f5a7edce8..0c24bb2c38a8 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1283,6 +1283,7 @@ in
   ragnarwm = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./ragnarwm.nix;
   rasdaemon = runTest ./rasdaemon.nix;
   rathole = runTest ./rathole.nix;
+  rauthy = runTest ./rauthy.nix;
   readarr = runTest ./readarr.nix;
   realm = runTest ./realm.nix;
   readeck = runTest ./readeck.nix;
diff --git a/nixos/tests/rauthy.nix b/nixos/tests/rauthy.nix
new file mode 100644
index 000000000000..c04468392e78
--- /dev/null
+++ b/nixos/tests/rauthy.nix
@@ -0,0 +1,77 @@
+{ lib, ... }:
+{
+  name = "rauthy";
+  meta.maintainers = with lib.maintainers; [
+    gepbird
+  ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    let
+      # Do not use this in production. This will make the secret world-readable
+      # in the Nix store
+      secrets = {
+        rauthy-secret-api.path = builtins.toString (
+          pkgs.writeText "rauthy-secret-api" "SuperSecureSecret1337"
+        );
+        rauthy-secret-raft.path = builtins.toString (
+          pkgs.writeText "rauthy-secret-raft" "SuperSecureSecret1337"
+        );
+      };
+    in
+    {
+      services.rauthy = {
+        enable = true;
+        settings = {
+          bootstrap = {
+            admin_email = "admin@localhost";
+          };
+          cluster = {
+            node_id = 1;
+            nodes = [ "1 localhost:8100 localhost:8200" ];
+            secret_api._secret_path = secrets.rauthy-secret-api.path;
+            secret_raft._secret_path = secrets.rauthy-secret-raft.path;
+          };
+          email = {
+            smtp_from = "Rauthy <rauthy@localhost>";
+            smtp_password = "password";
+            smtp_url = "localhost";
+            smtp_username = "username";
+          };
+          encryption = {
+            key_active = "q6u26";
+            keys = [ "q6u26/M0NFQzhSSldCY01rckJNa1JYZ3g2NUFtSnNOVGdoU0E=" ];
+          };
+          events = {
+            email = "admin@localhost";
+          };
+          server = {
+            proxy_mode = false;
+            pub_url = "localhost:8080";
+            scheme = "http";
+          };
+          webauthn = {
+            rp_id = "localhost";
+            rp_origin = "http://localhost:5173";
+          };
+        };
+      };
+
+      services.postgresql = {
+        enable = true;
+        ensureDatabases = [ "rauthy" ];
+        ensureUsers = [
+          {
+            name = "rauthy";
+            ensureDBOwnership = true;
+          }
+        ];
+      };
+    };
+
+  # TODO: write asserts, maybe add a mail server so it doesnt crash?
+  testScript = ''
+    machine.wait_for_unit("rauthy.service")
+    machine.succeed("sleep 5")
+  '';
+}
