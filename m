From: =?utf-8?q?Eduardo_Gonz=C3=A1lez?= <codexlynx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gowitness: init module
Date: Sat, 12 Apr 2025 19:08:55 +0000
Message-ID: <398196.patch.10b6062e4609@nixpkgs.nixlore.dev>
In-Reply-To: <398196@nixpkgs.nixlore.dev>
References: <398196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398196/commits/10b6062e4609a0a257321c7e00a6b819b96f97dd
X-GitHub-Login: codexlynx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/security/gowitness.nix | 142 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/gowitness.nix                     |  20 +++
 5 files changed, 166 insertions(+)
 create mode 100644 nixos/modules/services/security/gowitness.nix
 create mode 100644 nixos/tests/gowitness.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 342db4ea6b46..00f012bcbe48 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -244,6 +244,8 @@ Alongside many enhancements to NixOS modules and general system improvements, th
   Prometheus exporter for custom eBPF metrics. Available as
   [services.prometheus.exporters.ebpf](#opt-services.prometheus.exporters.ebpf.enable).
 
+- [gowitness](https://github.com/sensepost/gowitness), a web screenshot service. Available as [services.gowitness](option.html#opt-services.gowitness.enable)
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 ## Backward Incompatibilities {#sec-release-25.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a0889ddc18b5..a9308ce63914 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1420,6 +1420,7 @@
   ./services/security/esdm.nix
   ./services/security/fail2ban.nix
   ./services/security/fprintd.nix
+  ./services/security/gowitness.nix
   ./services/security/haveged.nix
   ./services/security/hockeypuck.nix
   ./services/security/hologram-agent.nix
diff --git a/nixos/modules/services/security/gowitness.nix b/nixos/modules/services/security/gowitness.nix
new file mode 100644
index 000000000000..59e07a1bf38f
--- /dev/null
+++ b/nixos/modules/services/security/gowitness.nix
@@ -0,0 +1,142 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.gowitness;
+in
+{
+
+  options.services.gowitness = {
+    enable = lib.mkEnableOption "Wether to enable gowitness.";
+
+    package = lib.mkPackageOption pkgs "gowitness" { };
+
+    debug = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Enable debug logging.
+      '';
+    };
+
+    quiet = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Silence (almost all) logging.
+      '';
+    };
+
+    dataPath = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/gowitness";
+      description = ''
+        The directory where gowitness stores its data files.
+      '';
+    };
+
+    screenshotPath = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/gowitness/screenshots";
+      description = ''
+        The path where screenshots are stored.
+      '';
+    };
+
+    dbUri = lib.mkOption {
+      type = lib.types.str;
+      default = "sqlite:///var/lib/gowitness/db.sqlite3";
+      example = "postgres://user:pass@host:port/db";
+      description = ''
+        The database URI to use. Supports SQLite, Postgres, and MySQL.
+      '';
+    };
+
+    host = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      description = ''
+        The host address to bind the webserver.
+      '';
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 7171;
+      description = ''
+        The host address to bind the webserver.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Open port in the firewall for the gowitness webserver.
+      '';
+    };
+
+    user = lib.mkOption {
+      type = lib.types.nonEmptyStr;
+      default = "gowitness";
+      description = ''
+        The gowitness service user.
+      '';
+    };
+
+    group = lib.mkOption {
+      type = lib.types.nonEmptyStr;
+      default = "gowitness";
+      description = ''
+        The gowitness service group.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.packages = [ cfg.package ];
+    systemd.services.gowitness = {
+      description = "gowitness";
+
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = "gowitness";
+        WorkingDirectory = cfg.dataPath;
+        Restart = "on-failure";
+      };
+
+      script = ''
+        ${lib.getExe cfg.package} report server \
+        --db-uri ${cfg.dbUri} \
+        --host ${cfg.host} \
+        --port ${toString cfg.port} \
+        --screenshot-path ${cfg.screenshotPath} \
+        ${if cfg.debug then "--debug-log \\" else ""}
+        ${if cfg.quiet then "--quiet" else ""}
+      '';
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+
+    users.users = lib.mkIf (cfg.user == "gowitness") {
+      gowitness = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = cfg.dataPath;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "gowitness") { gowitness = { }; };
+  };
+
+  meta.maintainers = with lib.maintainers; [ codexlynx ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 03a736fdd7dc..de13dc612b49 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -568,6 +568,7 @@ in
   gotenberg = handleTest ./gotenberg.nix { };
   gotify-server = handleTest ./gotify-server.nix { };
   gotosocial = runTest ./web-apps/gotosocial.nix;
+  gowitness = runTest ./gowitness.nix;
   grafana = handleTest ./grafana { };
   graphite = handleTest ./graphite.nix { };
   grav = runTest ./web-apps/grav.nix;
diff --git a/nixos/tests/gowitness.nix b/nixos/tests/gowitness.nix
new file mode 100644
index 000000000000..6ba2f71d597f
--- /dev/null
+++ b/nixos/tests/gowitness.nix
@@ -0,0 +1,20 @@
+{ lib, ... }:
+{
+  name = "gowitness";
+
+  nodes.machine = {
+    services.gowitness.enable = true;
+  };
+
+  testScript = ''
+    machine.wait_for_unit("gowitness.service")
+    machine.wait_for_open_port(7171)
+    machine.fail("journalctl -u gowitness.service | grep debug")
+    machine.succeed("journalctl -u gowitness.service | grep 127.0.0.1")
+    machine.succeed("journalctl -u gowitness.service | grep 7171")
+    machine.succeed("cat /etc/systemd/system/gowitness.service | grep User=gowitness")
+    machine.succeed("cat /etc/systemd/system/gowitness.service | grep Group=gowitness")
+  '';
+
+  meta.maintainers = with lib.maintainers; [ codexlynx ];
+}
