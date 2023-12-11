From: "Janik H." <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/homebox: init
Date: Mon, 11 Dec 2023 20:59:50 +0000
Message-ID: <273639.patch.1be4da08ac1c@nixpkgs.nixlore.dev>
In-Reply-To: <273639@nixpkgs.nixlore.dev>
References: <273639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273639/commits/1be4da08ac1ca43550965503ad83a7de4ba388ca
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/services/web-apps/homebox.nix | 91 +++++++++++++++++++++
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/homebox.nix                     | 32 ++++++++
 4 files changed, 125 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/homebox.nix
 create mode 100644 nixos/tests/homebox.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fee7c35ed8f4..7044a6149cea 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1274,6 +1274,7 @@
   ./services/web-apps/healthchecks.nix
   ./services/web-apps/hedgedoc.nix
   ./services/web-apps/hledger-web.nix
+  ./services/web-apps/homebox.nix
   ./services/web-apps/honk.nix
   ./services/web-apps/icingaweb2/icingaweb2.nix
   ./services/web-apps/icingaweb2/module-monitoring.nix
diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
new file mode 100644
index 000000000000..a971e27d10db
--- /dev/null
+++ b/nixos/modules/services/web-apps/homebox.nix
@@ -0,0 +1,91 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.homebox;
+in {
+  meta.maintainers = pkgs.homebox.meta.maintainers;
+
+  options.services.homebox = {
+
+    enable = lib.mkEnableOption "homebox";
+    package = lib.mkPackageOption pkgs "homebox" { };
+
+    environment = lib.mkOption {
+      default = { };
+      type = lib.types.attrsOf lib.types.str;
+      example = lib.literalExpression
+        ''
+          # Both of these defaults are /data/ which we defentivly don't want.
+          # The prefered thing would be if upstream just used the `$(pwd)` where the program is started in.
+          # Because that's the systemd-default and can also easily be used in a oci container.
+          {
+            HBOX_STORAGE_DATA = "/var/lib/homebox";
+            HBOX_STORAGE_SQLITE_URL = "/var/lib/homebox/homebox.db?_fk=1";
+          }
+        '';
+      description = lib.mdDoc "homebox config environment variables, for other options read the [documentation](https://hay-kot.github.io/homebox/quick-start/#env-variables-configuration)";
+    };
+    environmentFiles = lib.mkOption {
+      type = with lib.types; listOf path;
+      default = [ ];
+      example = [ "/root/homebox.env" ];
+      description = lib.mdDoc ''
+        File to load environment variables
+        from. This is helpful for specifying secrets.
+        Example content of environmentFile:
+        ```
+        HBOX_MAILER_USERNAME=homebox@example.com
+        HBOX_MAILER_PASSWORD=password
+        ```
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services = {
+      homebox = {
+        description = "Homebox Service";
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network-online.target" ];
+        wants = [ "network-online.target" ];
+        serviceConfig = {
+          DynamicUser = true;
+          WorkingDirectory = "%S/homebox";
+          StateDirectory = "homebox";
+          StateDirectoryMode = "0700";
+          UMask = "0007";
+          ConfigurationDirectory = "homebox";
+          EnvironmentFile = cfg.environmentFiles;
+          ExecStart = lib.getExe cfg.package;
+          Restart = "on-failure";
+          RestartSec = 15;
+          CapabilityBoundingSet = "";
+          # Security
+          NoNewPrivileges = true;
+          # Sandboxing
+          ProtectSystem = "strict";
+          ProtectHome = true;
+          PrivateTmp = true;
+          PrivateDevices = true;
+          PrivateUsers = true;
+          ProtectHostname = true;
+          ProtectClock = true;
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectKernelLogs = true;
+          ProtectControlGroups = true;
+          RestrictAddressFamilies = [ "AF_UNIX AF_INET AF_INET6" ];
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          PrivateMounts = true;
+          # System Call Filtering
+          SystemCallArchitectures = "native";
+          SystemCallFilter = "~@clock @privileged @cpu-emulation @debug @keyring @module @mount @obsolete @raw-io @reboot @setuid @swap";
+        };
+        inherit (cfg) environment;
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e0572e3bed9c..4d55a815080b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -395,6 +395,7 @@ in {
   hocker-fetchdocker = handleTest ./hocker-fetchdocker {};
   hockeypuck = handleTest ./hockeypuck.nix { };
   home-assistant = handleTest ./home-assistant.nix {};
+  homebox = handleTest ./homebox.nix {};
   hostname = handleTest ./hostname.nix {};
   hound = handleTest ./hound.nix {};
   hub = handleTest ./git/hub.nix {};
diff --git a/nixos/tests/homebox.nix b/nixos/tests/homebox.nix
new file mode 100644
index 000000000000..b7a4059be533
--- /dev/null
+++ b/nixos/tests/homebox.nix
@@ -0,0 +1,32 @@
+# This test does a basic functionality check for homebox
+
+{ system ? builtins.currentSystem
+, pkgs ? import ../.. { inherit system; config = { }; }
+}:
+
+let
+  inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
+in
+makeTest {
+  name = "homebox";
+  nodes = {
+    host1 = {
+      services.homebox = {
+        enable = true;
+        environment = {
+          HBOX_STORAGE_DATA = "/var/lib/homebox";
+          HBOX_STORAGE_SQLITE_URL = "/var/lib/homebox/homebox.db?_fk=1";
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    host1.wait_for_unit("homebox.service")
+    host1.wait_for_open_port(7745)
+    host1.succeed("curl http://localhost:7745 | grep 'Track, Organize, and Manage your Things.'")
+  '';
+}
+
