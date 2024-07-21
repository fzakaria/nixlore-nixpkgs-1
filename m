From: "AveryanAlex" <alex@averyan.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/yggdrasil-jumper: init module
Date: Sun, 21 Jul 2024 17:46:34 +0000
Message-ID: <328954.patch.ea23568f4fb1@nixpkgs.nixlore.dev>
In-Reply-To: <328954@nixpkgs.nixlore.dev>
References: <328954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328954/commits/ea23568f4fb10c0403a92d789960bb81a79855ef
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/yggdrasil-jumper.nix  | 114 ++++++++++++++++++
 3 files changed, 117 insertions(+)
 create mode 100644 nixos/modules/services/networking/yggdrasil-jumper.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 38168b312e41..e1deeb83b687 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -56,6 +56,8 @@
 
 - [Apache Tika](https://github.com/apache/tika), a toolkit that detects and extracts metadata and text from over a thousand different file types. Available as [services.tika](option.html#opt-services.tika).
 
+- [yggdrasil-jumper](https://github.com/one-d-wide/yggdrasil-jumper), a NAT traversal service for yggdrasil network. Available as [services.yggdrasil.jumper](option.html#opt-services.yggdrasil.jumper).
+
 ## Backward Incompatibilities {#sec-release-24.11-incompatibilities}
 
 - `transmission` package has been aliased with a `trace` warning to `transmission_3`. Since [Transmission 4 has been released last year](https://github.com/transmission/transmission/releases/tag/4.0.0), and Transmission 3 will eventually go away, it was decided perform this warning alias to make people aware of the new version. The `services.transmission.package` defaults to `transmission_3` as well because the upgrade can cause data loss in certain specific usage patterns (examples: [#5153](https://github.com/transmission/transmission/issues/5153), [#6796](https://github.com/transmission/transmission/issues/6796)). Please make sure to back up to your data directory per your usage:
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 14ff9fd8b68f..3f8c4d0b47b0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1252,6 +1252,7 @@
   ./services/networking/xl2tpd.nix
   ./services/networking/xray.nix
   ./services/networking/xrdp.nix
+  ./services/networking/yggdrasil-jumper.nix
   ./services/networking/yggdrasil.nix
   ./services/networking/zerobin.nix
   ./services/networking/zeronet.nix
diff --git a/nixos/modules/services/networking/yggdrasil-jumper.nix b/nixos/modules/services/networking/yggdrasil-jumper.nix
new file mode 100644
index 000000000000..b5a68063030c
--- /dev/null
+++ b/nixos/modules/services/networking/yggdrasil-jumper.nix
@@ -0,0 +1,114 @@
+{ config, lib, pkgs, utils, ... }:
+with lib;
+let
+  cfg = config.services.yggdrasil.jumper;
+  ygg-cfg = config.services.yggdrasil;
+
+  format = pkgs.formats.toml { };
+  configFile = format.generate "yggdrasil-jumper.toml" cfg.settings;
+in
+{
+  options = with types; {
+    services.yggdrasil.jumper = {
+      enable = mkEnableOption "the yggdrasil-jumper nat-traversal service";
+
+      package = mkPackageOption pkgs "yggdrasil-jumper" { };
+
+      openFirewall = mkOption {
+        type = bool;
+        default = true;
+        example = false;
+        description = "Open port specified in settings.listen_port.";
+      };
+
+      settings = mkOption {
+        type = format.type;
+        default = {
+          yggdrasil_listen = mkIf (builtins.hasAttr "Listen" ygg-cfg.settings ) ygg-cfg.settings.Listen;
+          allow_ipv4 = true;
+          allow_ipv6 = true;
+          listen_port = 4701;
+        };
+        defaultText = literalExpression ''
+          {
+            yggdrasil_listen = mkIf (builtins.hasAttr "Listen" ygg-cfg.settings ) ygg-cfg.settings.Listen;
+            allow_ipv4 = true;
+            allow_ipv6 = true;
+            listen_port = 4701;
+          }
+        '';
+        example = {
+          yggdrasil_admin_listen = [ "tcp://localhost:9001" ];
+          stun_servers = [
+            "stunserver.stunprotocol.org:3478"
+          ];
+          stun_randomize = false;
+        };
+        description = ''
+          Configuration for yggdrasil-jumper, as a Nix attribute set.
+
+          Warning: it isn't recommended to change listen_port, because
+          yggdrasil-jumper will connect only to nodes with the same port.
+
+          You can use the command `nix-shell -p yggdrasil-jumper --run "yggdrasil-jumper --print-default"`
+          to generate default configuration values with documentation.
+        '';
+      };
+
+      extraArgs = mkOption {
+        type = listOf str;
+        default = [ ];
+        example = [ "--loglevel" "debug" ];
+        description = "Extra command line arguments.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.yggdrasil-jumper = {
+      description = "Yggdrasil-jumper NAT Traversal Service";
+      after = [ "yggdrasil.service" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = utils.escapeSystemdExecArgs ([
+          (getExe cfg.package)
+          "--config"
+          configFile
+        ] ++ cfg.extraArgs);
+        Restart = "always";
+
+        DynamicUser = true;
+
+        User = "yggdrasil";
+        ReadOnlyPaths = ["/run/yggdrasil/yggdrasil.sock"];
+
+        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateIPC = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = "tmpfs";
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [];
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.settings.listen_port ];
+  };
+  meta = {
+    maintainers = with lib.maintainers; [ averyanalex ];
+  };
+}
