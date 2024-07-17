From: "Nishimara" <admin@abdulakh.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] nixos/zapret: init
Date: Wed, 17 Jul 2024 12:33:57 +0000
Message-ID: <327903.patch.0259fda308c8@nixpkgs.nixlore.dev>
In-Reply-To: <327903@nixpkgs.nixlore.dev>
References: <327903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327903/commits/0259fda308c81863c520a4e974e3d3f100407e46
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/zapret.nix  | 101 ++++++++++++++++++
 3 files changed, 104 insertions(+)
 create mode 100644 nixos/modules/services/networking/zapret.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index f1443aa0e2ff..349c5181aa20 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -44,6 +44,8 @@
 
 - [Apache Tika](https://github.com/apache/tika), a toolkit that detects and extracts metadata and text from over a thousand different file types. Available as [services.tika](option.html#opt-services.tika).
 
+- [Zapret](https://github.com/bol-van/zapret), an DPI bypass tool. Available as [services.zapret](option.html#opt-services.zapret)
+
 ## Backward Incompatibilities {#sec-release-24.11-incompatibilities}
 
 - `transmission` package has been aliased with a `trace` warning to `transmission_3`. Since [Transmission 4 has been released last year](https://github.com/transmission/transmission/releases/tag/4.0.0), and Transmission 3 will eventually go away, it was decided perform this warning alias to make people aware of the new version. The `services.transmission.package` defaults to `transmission_3` as well because the upgrade can cause data loss in certain specific usage patterns (examples: [#5153](https://github.com/transmission/transmission/issues/5153), [#6796](https://github.com/transmission/transmission/issues/6796)). Please make sure to back up to your data directory per your usage:
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5eac2ecf5fbc..7a314e970a73 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1249,6 +1249,7 @@
   ./services/networking/xray.nix
   ./services/networking/xrdp.nix
   ./services/networking/yggdrasil.nix
+  ./services/networking/zapret.nix
   ./services/networking/zerobin.nix
   ./services/networking/zeronet.nix
   ./services/networking/zerotierone.nix
diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
new file mode 100644
index 000000000000..0b8b700d48f9
--- /dev/null
+++ b/nixos/modules/services/networking/zapret.nix
@@ -0,0 +1,101 @@
+{ lib, config, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.zapret;
+in {
+  options.services.zapret = {
+    enable = mkEnableOption "DPI bypass multi platform service";
+
+    package = mkPackageOption pkgs "zapret" {};
+
+    settings = mkOption {
+      type = types.lines;
+      default = "";
+
+      example = ''
+        MODE="nfqws"
+        NFQWS_OPT_DESYNC="--dpi-desync-ttl=5"
+      '';
+
+      description = "
+        Rules for zapret to work. Run ```bash nix-shell -p zapret --command blockcheck``` to get values to pass here.
+
+        Config example can be found here https://github.com/bol-van/zapret/blob/${cfg.package.src.ref}/config
+      ";
+    };
+
+    firewallType = mkOption {
+      type = types.enum [ "iptables" "nftables" ];
+      default = if config.networking.nftables.enable then "nftables" else "iptables";
+      description = ''
+        Which firewall zapret should use
+      '';
+    };
+
+    disableIpv6 = mkOption {
+      type = types.bool;
+      # recommended by upstream
+      default = true;
+    };
+  };
+
+
+  config = mkIf cfg.enable {
+    users.users.tpws = {
+      isSystemUser = true;
+      group = "tpws";
+    };
+
+    users.groups.tpws = {};
+
+    systemd.services.zapret = {
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      path = with pkgs; [
+        (if cfg.firewallType == "iptables" then iptables else nftables)
+        gawk
+      ];
+
+      serviceConfig = {
+        Type = "forking";
+        Restart = "no";
+        TimeoutSec = "30sec";
+        IgnoreSIGPIPE = "no";
+        KillMode = "none";
+        GuessMainPID = "no";
+        RemainAfterExit = "no";
+        ExecStart = "${cfg.package}/bin/zapret start";
+        ExecStop = "${cfg.package}/bin/zapret stop";
+
+        EnvironmentFile = pkgs.writeText "${cfg.package.pname}-environment" (concatStrings [ ''
+          FWTYPE=${cfg.firewallType}
+          DISABLE_IPV6=${if cfg.disableIpv6 then "1" else "0"}
+
+        '' cfg.settings ]);
+
+        # hardening
+        DevicePolicy = "closed";
+        KeyringMode = "private";
+        PrivateTmp = true;
+        PrivateMounts = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        ProtectProc = "invisible";
+        RemoveIPC = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+      };
+    };
+
+    meta.maintainers = with maintainers; [ nishimara ];
+  };
+}
