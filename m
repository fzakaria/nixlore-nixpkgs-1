From: "Henrique Oliveira" <ho.henrique@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/jelu: init module
Date: Mon, 22 Dec 2025 12:55:10 +0000
Message-ID: <473285.patch.b502f3e029ad@nixpkgs.nixlore.dev>
In-Reply-To: <473285@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285/commits/b502f3e029ada55a9f04b6330dce38428f87603d
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/jelu.nix      | 278 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/jelu.nix                          |  22 ++
 5 files changed, 304 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/jelu.nix
 create mode 100644 nixos/tests/jelu.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 7165d778fb33..015e79a379a6 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -18,6 +18,8 @@
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
+- [Jelu](https://github.com/bayang/jelu), a self-hosted book tracking application. Available as [services.jelu](#opt-services.jelu.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 149e80a60f7a..ab6e6de6bf47 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1790,6 +1790,7 @@
   ./services/web-apps/invidious.nix
   ./services/web-apps/invoiceplane.nix
   ./services/web-apps/isso.nix
+  ./services/web-apps/jelu.nix
   ./services/web-apps/jirafeau.nix
   ./services/web-apps/jitsi-meet.nix
   ./services/web-apps/kanboard.nix
diff --git a/nixos/modules/services/web-apps/jelu.nix b/nixos/modules/services/web-apps/jelu.nix
new file mode 100644
index 000000000000..dad665e2b0f7
--- /dev/null
+++ b/nixos/modules/services/web-apps/jelu.nix
@@ -0,0 +1,278 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.jelu;
+  settingsFormat = pkgs.formats.yaml { };
+  configFile = settingsFormat.generate "application.yml" cfg.settings;
+in
+{
+  options.services.jelu = {
+    enable = lib.mkEnableOption "Jelu book tracking service";
+
+    package = lib.mkPackageOption pkgs "jelu" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "jelu";
+      description = "User account under which Jelu runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "jelu";
+      description = "Group under which Jelu runs.";
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/jelu";
+      description = "Directory to store Jelu database and files.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open ports in the firewall for Jelu.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 11111;
+      description = "Port on which Jelu listens.";
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        File containing environment variables to be passed to the Jelu service.
+        Useful for passing secrets like `SPRING_DATASOURCE_PASSWORD` or LDAP credentials.
+      '';
+    };
+
+    calibreSupport = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Enable Calibre metadata fetching support.
+        Note: This pulls in the full Calibre package which is large.
+      '';
+    };
+
+    settings = lib.mkOption {
+      description = ''
+        Configuration for Jelu, written to `application.yml`.
+        Refer to the [upstream documentation](https://bayang.github.io/jelu-web/)
+        for available options.
+      '';
+      default = { };
+      example = lib.literalExpression ''
+        {
+          jelu.cors.allowed-origins = [ "https://jelu.example.com" ];
+        }
+      '';
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+
+        options = {
+          server.port = lib.mkOption {
+            type = lib.types.port;
+            description = "Port Jelu listens on. Defaults to {option}`services.jelu.port`.";
+          };
+
+          jelu = {
+            database.path = lib.mkOption {
+              type = lib.types.str;
+              description = "Path to the Jelu database directory. Defaults to a subdirectory of {option}`services.jelu.dataDir`.";
+            };
+
+            files = {
+              images = lib.mkOption {
+                type = lib.types.str;
+                description = "Path to the Jelu images directory.";
+              };
+              imports = lib.mkOption {
+                type = lib.types.str;
+                description = "Path to the Jelu imports directory.";
+              };
+            };
+
+            session.duration = lib.mkOption {
+              type = lib.types.int;
+              default = 604800;
+              description = "Session duration in seconds.";
+            };
+
+            cors.allowed-origins = lib.mkOption {
+              type = lib.types.listOf lib.types.str;
+              description = "List of CORS allowed origins.";
+            };
+          };
+
+          spring = {
+            datasource = {
+              driver-class-name = lib.mkOption {
+                type = lib.types.str;
+                default = "org.sqlite.JDBC";
+                description = "JDBC driver class name.";
+              };
+
+              username = lib.mkOption {
+                type = lib.types.str;
+                default = "jelu_user";
+                description = "Database username.";
+              };
+
+              password = lib.mkOption {
+                type = lib.types.str;
+                default = "mypass1234";
+                description = ''
+                  Database password. This is the upstream default for SQLite and
+                  is effectively unused for local SQLite databases.
+                  For production use, consider setting this via
+                  {option}`services.jelu.environmentFile` using `SPRING_DATASOURCE_PASSWORD`.
+                '';
+              };
+            };
+          };
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.jelu.settings = {
+      server.port = lib.mkDefault cfg.port;
+      jelu = {
+        database.path = lib.mkDefault "${cfg.dataDir}/database";
+        files = {
+          images = lib.mkDefault "${cfg.dataDir}/files/images";
+          imports = lib.mkDefault "${cfg.dataDir}/files/imports";
+        };
+        cors.allowed-origins = lib.mkDefault [
+          "http://localhost:${toString cfg.settings.server.port}"
+        ];
+      }
+      // lib.optionalAttrs cfg.calibreSupport {
+        metadata.calibre.path = "${pkgs.calibre}/bin/fetch-ebook-metadata";
+      };
+    };
+
+    users.users = lib.mkIf (cfg.user == "jelu") {
+      jelu = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = cfg.dataDir;
+        createHome = true;
+        description = "Jelu service user";
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "jelu") {
+      jelu = { };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.server.port ];
+
+    systemd.tmpfiles.settings."10-jelu" = {
+      "${cfg.settings.jelu.database.path}".d = {
+        user = cfg.user;
+        group = cfg.group;
+        mode = "0750";
+      };
+      "${cfg.dataDir}/files".d = {
+        user = cfg.user;
+        group = cfg.group;
+        mode = "0750";
+      };
+      "${cfg.settings.jelu.files.images}".d = {
+        user = cfg.user;
+        group = cfg.group;
+        mode = "0750";
+      };
+      "${cfg.settings.jelu.files.imports}".d = {
+        user = cfg.user;
+        group = cfg.group;
+        mode = "0750";
+      };
+    };
+
+    systemd.services.jelu = {
+      description = "Jelu book tracking service";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = {
+        HOME = cfg.dataDir;
+        SSL_CERT_FILE = "/etc/ssl/certs/ca-certificates.crt";
+      }
+      // lib.optionalAttrs cfg.calibreSupport {
+        QTWEBENGINE_DISABLE_SANDBOX = "1";
+        QT_QPA_PLATFORM = "offscreen";
+        QTWEBENGINE_CHROMIUM_FLAGS = "--disable-gpu";
+        XDG_CONFIG_HOME = "${cfg.dataDir}/.config";
+        XDG_CACHE_HOME = "${cfg.dataDir}/.cache";
+      };
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = "jelu";
+        StateDirectoryMode = "0750";
+        WorkingDirectory = cfg.dataDir;
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        ExecStart = "${lib.getExe cfg.package} --spring.config.additional-location=file:${configFile}";
+        Restart = "on-failure";
+        RestartSec = "10s";
+
+        # Hardening
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ReadWritePaths = [ cfg.dataDir ];
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = false; # Java requires this to be false due to JIT
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        ProtectClock = true;
+        SystemCallArchitectures = "native";
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        RemoveIPC = true;
+        UMask = "0077";
+        SystemCallFilter = [
+          "~@clock"
+          "~@cpu-emulation"
+          "~@debug"
+          "~@module"
+          "~@mount"
+          "~@obsolete"
+          "~@raw-io"
+          "~@reboot"
+          "~@swap"
+        ];
+      };
+    };
+
+    meta = {
+      maintainers = with lib.maintainers; [ m0streng0 ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 20e00e396f2c..efbbdeb63009 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -937,6 +937,7 @@ in
   jackett = runTest ./jackett.nix;
   jellyfin = runTest ./jellyfin.nix;
   jellystat = runTest ./jellystat.nix;
+  jelu = runTest ./jelu.nix;
   jenkins = runTest ./jenkins.nix;
   jenkins-cli = runTest ./jenkins-cli.nix;
   jibri = runTest ./jibri.nix;
diff --git a/nixos/tests/jelu.nix b/nixos/tests/jelu.nix
new file mode 100644
index 000000000000..24e38a963646
--- /dev/null
+++ b/nixos/tests/jelu.nix
@@ -0,0 +1,22 @@
+{ lib, ... }:
+{
+  name = "jelu";
+  meta.maintainers = with lib.maintainers; [ m0streng0 ];
+
+  containers.machine = {
+    services.jelu = {
+      enable = true;
+      openFirewall = true;
+    };
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("jelu.service")
+    machine.wait_for_open_port(11111)
+
+    machine.wait_until_succeeds("curl -fsS http://localhost:11111/ | grep -F '<title>Jelu</title>'")
+    machine.succeed("curl -fsS http://localhost:11111/sw.js | grep -F 'workbox'")
+    machine.succeed("test -s /var/lib/jelu/database/jelu.db")
+  '';
+}
