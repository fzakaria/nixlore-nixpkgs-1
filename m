From: "Felix Zieger" <67903933+felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/modules/services/web-apps: add nostr-rs-relay
Date: Fri, 13 Dec 2024 22:03:22 +0000
Message-ID: <365038.patch.70c8d6aae22f@nixpkgs.nixlore.dev>
In-Reply-To: <365038@nixpkgs.nixlore.dev>
References: <365038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365038/commits/70c8d6aae22f03e2288bcd72e794c0e590d0b17b
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/web-apps/nostr-rs-relay.nix      | 97 +++++++++++++++++++
 3 files changed, 100 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/nostr-rs-relay.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 5c5b2470e2d3..bc9dde73c4a4 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -36,6 +36,8 @@
 
 - [waagent](https://github.com/Azure/WALinuxAgent), the Microsoft Azure Linux Agent (waagent) manages Linux provisioning and VM interaction with the Azure Fabric Controller. Available with [services.waagent](options.html#opt-services.waagent.enable).
 
+- [nostr-rs-relay](https://git.sr.ht/~gheartsfield/nostr-rs-relay/), This is a nostr relay, written in Rust. Available as [services.nostr-rs-relay](options.html#opt-services.nostr-rs-relay.enable).
+
 - [mqtt-exporter](https://github.com/kpetremann/mqtt-exporter/), a Prometheus exporter for exposing messages from MQTT. Available as [services.prometheus.exporters.mqtt](#opt-services.prometheus.exporters.mqtt.enable).
 
 - [Buffyboard](https://gitlab.postmarketos.org/postmarketOS/buffybox/-/tree/master/buffyboard), a framebuffer on-screen keyboard. Available as [services.buffyboard](option.html#opt-services.buffyboard).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8a3e8b898a9a..08f596ac20fe 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1506,6 +1506,7 @@
   ./services/web-apps/nexus.nix
   ./services/web-apps/nifi.nix
   ./services/web-apps/node-red.nix
+  ./services/web-apps/nostr-rs-relay.nix
   ./services/web-apps/ocis.nix
   ./services/web-apps/onlyoffice.nix
   ./services/web-apps/openvscode-server.nix
diff --git a/nixos/modules/services/web-apps/nostr-rs-relay.nix b/nixos/modules/services/web-apps/nostr-rs-relay.nix
new file mode 100644
index 000000000000..43266d62b613
--- /dev/null
+++ b/nixos/modules/services/web-apps/nostr-rs-relay.nix
@@ -0,0 +1,97 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.nostr-rs-relay;
+  settingsFormat = pkgs.formats.toml { };
+  configFile = settingsFormat.generate "config.toml" (
+    cfg.settings
+    // {
+      database = {
+        data_directory = config.services.nostr-rs-relay.dataDir;
+      };
+      network = {
+        port = config.services.nostr-rs-relay.port;
+      };
+    }
+  );
+in
+{
+  options.services.nostr-rs-relay = {
+    enable = lib.mkEnableOption { };
+
+    package = lib.mkPackageOption pkgs "nostr-rs-relay" { };
+
+    port = lib.mkOption {
+      default = 12849;
+      type = lib.types.port;
+      description = ''
+        Listen on this port.
+      '';
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/nostr-rs-relay";
+      description = lib.mdDoc "Directory for SQLite files.";
+    };
+
+    settings = lib.mkOption {
+      inherit (settingsFormat) type;
+      default = { };
+      description = lib.mdDoc ''
+        See https://git.sr.ht/~gheartsfield/nostr-rs-relay/#configuration for documentation.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.nostr-rs-relay = {
+      description = "nostr-rs-relay";
+      wants = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/nostr-rs-relay --config ${configFile}";
+        DynamicUser = true;
+        Restart = "on-failure";
+        Type = "simple";
+
+        ReadWritePaths = [ cfg.dataDir ];
+
+        RuntimeDirectory = "nostr-rs-relay";
+        StateDirectory = "nostr-rs-relay";
+
+        PrivateTmp = true;
+        PrivateUsers = true;
+        PrivateDevices = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        NoNewPrivileges = true;
+        MemoryDenyWriteExecute = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectClock = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        ProtectControlGroups = true;
+        LockPersonality = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        RestrictRealtime = true;
+        ProtectHostname = true;
+        CapabilityBoundingSet = "";
+        SystemCallFilter = [
+          "@system-service"
+        ];
+        SystemCallArchitectures = "native";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ felixzieger ];
+}
