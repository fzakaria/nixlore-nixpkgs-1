From: "Thomas" <thomas@mcth.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] Adding quickwit service
Date: Mon, 29 Apr 2024 18:45:16 +0000
Message-ID: <307808.patch.a20034bbcdf3@nixpkgs.nixlore.dev>
In-Reply-To: <307808@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808/commits/a20034bbcdf313600d20dbd91731486df81d2720
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/quickwit.nix | 74 ++++++++++++++++++++++
 nixos/tests/quickwit.nix                   | 20 ++++++
 2 files changed, 94 insertions(+)
 create mode 100644 nixos/modules/services/search/quickwit.nix
 create mode 100644 nixos/tests/quickwit.nix

diff --git a/nixos/modules/services/search/quickwit.nix b/nixos/modules/services/search/quickwit.nix
new file mode 100644
index 000000000000..50df61770c92
--- /dev/null
+++ b/nixos/modules/services/search/quickwit.nix
@@ -0,0 +1,74 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.quickwit;
+  settingsFormat = pkgs.formats.yaml { };
+  configFile = settingsFormat.generate "quickwit.yaml" cfg.settings;
+in
+{
+  options.services.quickwit = {
+    package = mkOption {
+      type = types.package;
+      description = "Quickwit package to use.";
+    };
+
+    enable = mkEnableOption "Quickwit search engine";
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = "Environment file to pass to the systemd service.";
+    };
+
+    settings = mkOption {
+      description = "Quickwit settings.";
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+
+        options = {
+          listen_address = mkOption {
+            type = types.str;
+            default = "127.0.0.1";
+            description = "Address to listen on.";
+          };
+
+          data_dir = mkOption {
+            type = types.path;
+            default = "/var/lib/quickwit";
+            description = "Path to the directory where Quickwit will store its data.";
+          };
+
+        };
+      };
+    };
+  };
+  config = mkIf cfg.enable {
+    users.users.quickwit = {
+      description = "Quickwit daemon user";
+      isSystemUser = true;
+      group = "quickwit";
+    };
+    users.groups.quickwit = {};
+    system.activationScripts.makeQuickwitDir = ''
+      mkdir -p ${cfg.settings.data_dir}
+      chown -R quickwit:quickwit ${cfg.settings.data_dir}
+    '';
+    systemd.services.quickwit = {
+      description = "Quickwit search engine";
+      after = [ "network.target" "network-online.target" ];
+      wants = [ "network.target" "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+      restartTriggers = [ configFile ] ++ (lib.optional (cfg.environmentFile != null) cfg.environmentFile);
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/quickwit run --config ${configFile}";
+        StateDirectory = cfg.settings.data_dir;
+        User = "quickwit";
+        Group = "quickwit";
+        ProtectHome = true;
+        NoNewPrivileges = true;
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+      };
+    };
+  };
+  meta.maintainers = with maintainers; [ tcheronneau ];
+}
diff --git a/nixos/tests/quickwit.nix b/nixos/tests/quickwit.nix
new file mode 100644
index 000000000000..4ec8421c298a
--- /dev/null
+++ b/nixos/tests/quickwit.nix
@@ -0,0 +1,20 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "quickwit";
+
+  nodes.machine = { config, pkgs, ... }: {
+    services.quickwit = {
+      enable = true;
+      settings = {
+        Listen = "127.0.0.1";
+        Port = 7280;
+      };
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("quickwit.service")
+    machine.wait_for_open_port(7280)
+
+    machine.succeed('curl --fail http://localhost:7280/api/v1/version')
+  '';
+})
