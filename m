From: "Remy D. Farley" <one-d-wide@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/yggdrasil-jumper: init
Date: Wed, 19 Jun 2024 19:35:01 +0000
Message-ID: <321098.patch.c792934b6afd@nixpkgs.nixlore.dev>
In-Reply-To: <321098@nixpkgs.nixlore.dev>
References: <321098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321098/commits/c792934b6afd840e3769694049dea47f3524d47d
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/yggdrasil-jumper.nix  | 173 ++++++++++++++++++
 3 files changed, 176 insertions(+)
 create mode 100644 nixos/modules/services/networking/yggdrasil-jumper.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index fd625646c11e..b475bc99684b 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -49,6 +49,8 @@
 
 - [Omnom](https://github.com/asciimoo/omnom), a webpage bookmarking and snapshotting service. Available as [services.omnom](options.html#opt-services.omnom.enable).
 
+- [Yggdrasil-Jumper](https://github.com/one-d-wide/yggdrasil-jumper) is an independent project that aims to transparently reduce latency of a connection over Yggdrasil network, utilizing NAT traversal to automatically bypass intermediary nodes.
+
 - [Zenoh](https://zenoh.io/), a pub/sub/query protocol with low overhead. The Zenoh router daemon is available as [services.zenohd](options.html#opt-services.zenohd.enable)
 
 - [ytdl-sub](https://github.com/jmbannon/ytdl-sub), a tool that downloads media via yt-dlp and prepares it for your favorite media player, including Kodi, Jellyfin, Plex, Emby, and modern music players. Available as [services.ytdl-sub](options.html#opt-services.ytdl-sub.instances).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c8f6dbb22a37..95bd6ca42e84 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1326,6 +1326,7 @@
   ./services/networking/xrdp.nix
   ./services/networking/yggdrasil.nix
   ./services/networking/zapret.nix
+  ./services/networking/yggdrasil-jumper.nix
   ./services/networking/zerobin.nix
   ./services/networking/zenohd.nix
   ./services/networking/zeronet.nix
diff --git a/nixos/modules/services/networking/yggdrasil-jumper.nix b/nixos/modules/services/networking/yggdrasil-jumper.nix
new file mode 100644
index 000000000000..d26a69d89eea
--- /dev/null
+++ b/nixos/modules/services/networking/yggdrasil-jumper.nix
@@ -0,0 +1,173 @@
+{ config, lib, pkgs, ... }:
+
+let
+  inherit (lib)
+    escapeShellArgs
+    filter
+    hasPrefix
+    mapAttrsToList
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    ;
+  format = pkgs.formats.toml { };
+in
+{
+  options =
+    let
+      inherit (lib.types)
+        bool
+        enum
+        lines
+        listOf
+        str
+        ;
+    in
+    {
+      services.yggdrasil-jumper = {
+        enable = mkEnableOption "the Yggdrasil Jumper system service";
+
+        retrieveListenAddresses = mkOption {
+          type = bool;
+          default = true;
+          description = ''
+            Automatically retrieve listen addresses from the Yggdrasil router configuration.
+
+            See `yggdrasil_listen` option in Yggdrasil Jumper configuration.
+          '';
+        };
+
+        appendListenAddresses = mkOption {
+          type = bool;
+          default = true;
+          description = ''
+            Append Yggdrasil router configuration with listeners on loopback
+            addresses (`127.0.0.1`) and preselected ports to support peering
+            using client-server protocols like `quic` and `tls`.
+
+            See `Listen` option in Yggdrasil router configuration.
+          '';
+        };
+
+        settings = mkOption {
+          type = format.type;
+          default = { };
+          example = {
+            listen_port = 9999;
+            whitelist = [
+              "<IPv6 address of a remote node>"
+            ];
+          };
+          description = ''
+            Configuration for Yggdrasil Jumper as a Nix attribute set.
+          '';
+        };
+
+        extraConfig = mkOption {
+          type = lines;
+          default = "";
+          example = ''
+            listen_port = 9999;
+            whitelist = [
+              "<IPv6 address of a remote node>"
+            ];
+          '';
+          description = ''
+            Configuration for Yggdrasil Jumper in plaintext.
+          '';
+        };
+
+        package = mkPackageOption pkgs "yggdrasil-jumper" { };
+
+        logLevel = mkOption {
+          type = enum [ "off" "error" "warn" "info" "debug" "trace" ];
+          default = "info";
+          description = ''
+            Set logging verbosity for Yggdrasil Jumper.
+          '';
+        };
+
+        extraArgs = mkOption {
+          type = listOf str;
+          default = [ ];
+          description = ''
+            Extra command line arguments for Yggdrasil Jumper.
+          '';
+        };
+      };
+    };
+
+  config =
+    let
+      cfg = config.services.yggdrasil-jumper;
+
+      # Generate, concatenate and validate config file
+      jumperSettings = format.generate "yggdrasil-jumper-settings" cfg.settings;
+      jumperExtraConfig = pkgs.writeText "yggdrasil-jumper-extra-config" cfg.extraConfig;
+      jumperConfig =
+        pkgs.runCommand
+          "yggdrasil-jumper-config"
+          { }
+          ''
+            cat ${jumperSettings} ${jumperExtraConfig} \
+              | tee $out \
+              | ${cfg.package}/bin/yggdrasil-jumper --validate --config -
+          '';
+    in
+    mkIf cfg.enable {
+      assertions = [{
+        assertion = config.services.yggdrasil.enable;
+        message = "`services.yggdrasil.enable` must be true for `yggdrasil-jumper` to operate";
+      }];
+
+      services.yggdrasil.settings.Listen =
+        let
+          # By default linux dynamically alocates ports in range 32768..60999
+          # `sysctl net.ipv4.ip_local_port_range`
+          # See: https://xkcd.com/221/
+          prot_port = { "tls" = 11814; "quic" = 11814; };
+        in
+        mkIf
+          (cfg.retrieveListenAddresses && cfg.appendListenAddresses)
+          (mapAttrsToList (prot: port: "${prot}://127.0.0.1:${toString port}") prot_port);
+
+      services.yggdrasil-jumper.settings = {
+        yggdrasil_admin_listen = [ "unix:///run/yggdrasil/yggdrasil.sock" ];
+        yggdrasil_listen =
+          mkIf
+            cfg.retrieveListenAddresses
+            (filter (a: !hasPrefix "tcp://" a) config.services.yggdrasil.settings.Listen);
+      };
+
+      systemd.services.yggdrasil-jumper = {
+        description = "Yggdrasil Jumper Service";
+        after = [ "yggdrasil.service" ];
+        unitConfig.BindsTo = [ "yggdrasil.service" ];
+        wantedBy = [ "multi-user.target" ];
+
+        serviceConfig = {
+          User = "yggdrasil";
+          DynamicUser = true;
+
+          # TODO: Remove this delay after support for proper startup notification lands in `yggdrasil-go`
+          ExecStartPre = "${pkgs.coreutils}/bin/sleep 5";
+          ExecStart = escapeShellArgs ([ "${cfg.package}/bin/yggdrasil-jumper" "--loglevel" "${cfg.logLevel}" "--config" "${jumperConfig}" ] ++ cfg.extraArgs);
+          KillSignal = "SIGINT";
+
+          MemoryDenyWriteExecute = true;
+          ProtectControlGroups = true;
+          ProtectHome = "tmpfs";
+          RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [ "@system-service" "~@privileged" ];
+        };
+      };
+
+      environment.systemPackages = [ cfg.package ];
+    };
+
+  meta.maintainers = with lib.maintainers; [ one-d-wide ];
+}
