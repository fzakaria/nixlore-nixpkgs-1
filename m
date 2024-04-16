From: "Matt Christ" <matt@christ.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/plandex-server: init
Date: Tue, 16 Apr 2024 22:02:38 +0000
Message-ID: <304645.patch.3687a92f163a@nixpkgs.nixlore.dev>
In-Reply-To: <304645@nixpkgs.nixlore.dev>
References: <304645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304645/commits/3687a92f163af1dc5dbe61f5b3a3264b71c03b60
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/misc/plandex-server.nix  | 183 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/plandex-server.nix                |  19 ++
 pkgs/by-name/pl/plandex-server/package.nix    |   4 +
 5 files changed, 208 insertions(+)
 create mode 100644 nixos/modules/services/misc/plandex-server.nix
 create mode 100644 nixos/tests/plandex-server.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 786f838bc6c6..ee51d6402c4e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -761,6 +761,7 @@
   ./services/misc/parsoid.nix
   ./services/misc/persistent-evdev.nix
   ./services/misc/pinnwand.nix
+  ./services/misc/plandex-server.nix
   ./services/misc/plex.nix
   ./services/misc/plikd.nix
   ./services/misc/podgrab.nix
diff --git a/nixos/modules/services/misc/plandex-server.nix b/nixos/modules/services/misc/plandex-server.nix
new file mode 100644
index 000000000000..f884f3f9de05
--- /dev/null
+++ b/nixos/modules/services/misc/plandex-server.nix
@@ -0,0 +1,183 @@
+{ config, pkgs, lib, ... }:
+let
+  inherit (lib) mkOption types mdDoc mkIf;
+  cfg = config.services.plandex-server;
+in
+{
+  options = {
+    services.plandex-server = {
+      enable = lib.mkEnableOption (mdDoc "Plandex Server");
+
+      package = lib.mkPackageOption pkgs "plandex-server" { };
+
+      port = mkOption {
+        type = types.port;
+        default = 8088;
+        description = mdDoc "The port the plandex server should listen on.";
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = mdDoc "Open ports in the firewall for the plandex server.";
+      };
+
+      stateDir = mkOption {
+        default = "/var/lib/plandex";
+        type = types.str;
+        description = lib.mdDoc "Plandex data directory.";
+      };
+
+      database = {
+        createLocally = mkOption {
+          type = types.bool;
+          default = true;
+          description = (mdDoc "Create the database and database user locally.");
+        };
+        uri = mkOption {
+          type = types.nullOr types.str;
+          default = "postgresql:///plandex?host=/run/postgresql";
+          example = "postgresql://plandex@localhost:5432/plandex";
+          description = mdDoc "URI to the database.";
+        };
+      };
+      smtp = mkOption {
+        default = null;
+        description = mdDoc "SMTP settings for plandex-server.";
+        type = types.nullOr (types.submodule {
+          options = {
+            host = mkOption {
+              type = types.str;
+              description = mdDoc "SMTP server to use.";
+            };
+            port = mkOption {
+              type = types.port;
+              description = mdDoc "Port for the SMTP server.";
+            };
+            user = mkOption {
+              type = types.str;
+              description = mdDoc "User for the SMTP server.";
+            };
+            passwordFile = mkOption {
+              type = types.str;
+              description = mdDoc "File containing password for the SMTP server.";
+            };
+            from = mkOption {
+              type = types.nullOr types.str;
+              description = mdDoc "From address to use for the SMTP server.";
+              default = null;
+            };
+          };
+        });
+      };
+
+      goEnv = mkOption {
+        type = types.enum [ "production" "development" ];
+        default = "production";
+        description = mdDoc "Specifies the type of environment to run. One of 'development' or 'production'.";
+      };
+    };
+  };
+  config = mkIf cfg.enable {
+    warnings =
+      if cfg.goEnv == "production" && isNull cfg.smtp
+      then [
+        "SMTP settings should be specified for Plandex registrations and invites to work."
+      ]
+      else [ ];
+    assertions = [
+      {
+        assertion = cfg.database.createLocally -> config.services.postgresql.enable;
+        message = "Postgresql must be enabled to create the local database";
+      }
+    ];
+    services.postgresql = mkIf cfg.database.createLocally {
+      enable = true;
+      ensureUsers = [{
+        name = "plandex";
+        ensureDBOwnership = true;
+      }];
+      ensureDatabases = [ "plandex" ];
+    };
+
+    systemd.services.plandex = {
+      description = "plandex server";
+      requires = lib.optionals cfg.database.createLocally [ "postgresql.service" ];
+      after = [ "network.target" ] ++ lib.optionals cfg.database.createLocally [ "postgresql.service" ];
+      wantedBy = [ "multi-user.target" ];
+
+      path = [
+        pkgs.git
+      ];
+
+      serviceConfig = {
+        ExecStartPre = mkIf (! isNull cfg.smtp)
+          ("+" + pkgs.writeShellScript "preStart" ''
+            echo "export SMTP_PASSWORD=$(cat ${cfg.smtp.passwordFile})" > "${cfg.stateDir}/.smtp_pass"
+            chown plandex:plandex "${cfg.stateDir}/.smtp_pass"
+          '');
+        ExecStart = (pkgs.writeShellScript "start" ''
+          ${lib.optionalString (! isNull cfg.smtp) ''source "${cfg.stateDir}/.smtp_pass"''}
+          ${lib.getExe cfg.package}
+        '');
+        RuntimeDirectory = "plandex";
+        RuntimeDirectoryMode = "0700";
+        WorkingDirectory = cfg.stateDir;
+        StateDirectory = "plandex";
+        DynamicUser = true;
+        User = "plandex";
+        Group = "plandex";
+
+        # Hardening
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        MemoryDenyWriteExecute = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "full";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          # Required for connecting to database sockets,
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        UMask = "0077";
+      };
+
+      environment = {
+        DATABASE_URL = cfg.database.uri;
+        PORT = toString cfg.port;
+        HOME = cfg.stateDir;
+        GOENV = cfg.goEnv;
+      } // (if (! isNull cfg.smtp) then {
+        SMTP_HOST = cfg.smtp.host;
+        SMTP_PORT = toString cfg.smtp.port;
+        SMTP_USER = cfg.smtp.user;
+        SMTP_FROM = cfg.smtp.from;
+      } else { });
+    };
+
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8961bbc075c9..989ef4e3fe65 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -714,6 +714,7 @@ in {
   phylactery = handleTest ./web-apps/phylactery.nix {};
   pict-rs = handleTest ./pict-rs.nix {};
   pinnwand = handleTest ./pinnwand.nix {};
+  plandex-server = handleTest ./plandex-server.nix {};
   plantuml-server = handleTest ./plantuml-server.nix {};
   plasma-bigscreen = handleTest ./plasma-bigscreen.nix {};
   plasma5 = handleTest ./plasma5.nix {};
diff --git a/nixos/tests/plandex-server.nix b/nixos/tests/plandex-server.nix
new file mode 100644
index 000000000000..1bc9786d1458
--- /dev/null
+++ b/nixos/tests/plandex-server.nix
@@ -0,0 +1,19 @@
+import ./make-test-python.nix ({ pkgs, lib, ...} : {
+  name = "plandex-server";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ mattchrist ];
+  };
+
+  nodes.machine = { pkgs, ... }: {
+    services.plandex-server = {
+      enable = true;
+      database.createLocally = true;
+      port = 8080;
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_open_port(8080)
+    machine.succeed('${lib.getExe pkgs.curl} --fail-with-body http://localhost:8080/health')
+  '';
+})
diff --git a/pkgs/by-name/pl/plandex-server/package.nix b/pkgs/by-name/pl/plandex-server/package.nix
index 16a99f7ea0ae..7472a4e278d8 100644
--- a/pkgs/by-name/pl/plandex-server/package.nix
+++ b/pkgs/by-name/pl/plandex-server/package.nix
@@ -4,6 +4,7 @@
 , runCommand
 , git
 , nix-update-script
+, nixosTests
 ,
 }:
 buildGoModule rec {
@@ -35,6 +36,9 @@ buildGoModule rec {
     cp -a $src/app/server/migrations $out/share/plandex/
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) plandex-server;
+  };
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
