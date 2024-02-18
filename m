From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/filebrowser: init module
Date: Sun, 18 Feb 2024 13:08:50 +0000
Message-ID: <289750.patch.eb40383d2637@nixpkgs.nixlore.dev>
In-Reply-To: <289750@nixpkgs.nixlore.dev>
References: <289750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289750/commits/eb40383d2637eeaf9cb2f2c9686216d700191766
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 .../manual/release-notes/rl-2405.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/filebrowser.nix | 181 ++++++++++++++++++
 3 files changed, 184 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/filebrowser.nix

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 0fd44f067331..b997f0648b5c 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -181,6 +181,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - [systemd-lock-handler](https://git.sr.ht/~whynothugo/systemd-lock-handler/), a bridge between logind D-Bus events and systemd targets. Available as [services.systemd-lock-handler.enable](#opt-services.systemd-lock-handler.enable).
 
+- [filebrowser](https://github.com/filebrowser/filebrowser), a web application for managing files and directories. Available as [services.filebrowser.enable](#opt-services.filebrowser.enable).
+
 - [wastebin](https://github.com/matze/wastebin), a pastebin server written in rust. Available as [services.wastebin](#opt-services.wastebin.enable).
 
 - [Mealie](https://nightly.mealie.io/), a self-hosted recipe manager and meal planner with a RestAPI backend and a reactive frontend application built in NuxtJS for a pleasant user experience for the whole family. Available as [services.mealie](#opt-services.mealie.enable)
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 29c373788c1f..eaac43ddd652 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1338,6 +1338,7 @@
   ./services/web-apps/engelsystem.nix
   ./services/web-apps/ethercalc.nix
   ./services/web-apps/firefly-iii.nix
+  ./services/web-apps/filebrowser.nix
   ./services/web-apps/fluidd.nix
   ./services/web-apps/freshrss.nix
   ./services/web-apps/galene.nix
diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
new file mode 100644
index 000000000000..4813a8ce9848
--- /dev/null
+++ b/nixos/modules/services/web-apps/filebrowser.nix
@@ -0,0 +1,181 @@
+{ config, lib, pkgs, ... }:
+
+let
+  inherit (lib) generators types hasPrefix literalExpression mkEnableOption mkIf
+                mkOption mkPackageOption optional optionalAttrs;
+
+  cfg = config.services.filebrowser;
+  enableDynamicUser =
+    assert cfg.user != "filebrowser" -> cfg.group != "filebrowser";
+    cfg.user == "filebrowser";
+  enableTls =
+    assert cfg.tlsCertificate != null -> cfg.tlsCertificateKey != null;
+    cfg.tlsCertificate != null;
+
+  configFile = pkgs.writeText "filebrowser-config.json" (generators.toJSON {} ({
+      database = "/var/lib/filebrowser/filebrowser.db";
+      root = cfg.rootDir;
+      inherit (cfg) address port;
+    } // (optionalAttrs enableTls {
+      cert = cfg.tlsCertificate;
+      key = cfg.tlsCertificateKey;
+    })
+    // (optionalAttrs (cfg.baseUrl != null) { baseurl = cfg.baseUrl; })
+    // (optionalAttrs (cfg.cacheDir != null) { cache-dir = cfg.cacheDir; })
+    // (optionalAttrs cfg.disableThumbnails { disable-thumbnails = true; })
+    // (optionalAttrs cfg.disablePreviewResize { disable-preview-resize = true; })
+    // (optionalAttrs cfg.disableCommandRunner { disable-exec = true; })
+    // (optionalAttrs cfg.disableTypeDetectionByHeader { disable-type-detection-by-header = true; })
+  ));
+in
+{
+  options.services.filebrowser = {
+    enable = mkEnableOption
+      "File Browser is a web application for managing files and directories";
+
+    package = mkPackageOption pkgs "filebrowser" { };
+
+    # https://github.com/filebrowser/filebrowser/blob/bd3c1941ff8289a5dae877e08f7e25fa9b2a92c5/cmd/root.go#L56
+    address = mkOption {
+      type = types.str;
+      default = "127.0.0.1";
+      example = literalExpression "0.0.0.0";
+      description = ''
+        Address the service should listen on.
+      '';
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 8080;
+      description = "Port the service should listen on.";
+    };
+
+    tlsCertificate = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = "Optional TLS certificate";
+    };
+
+    tlsCertificateKey = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        Key for TLS certificate. Must be set if `services.filebrowser.tlsCertficate`
+        is used.
+      '';
+    };
+
+    rootDir = mkOption {
+      type = types.path;
+      default = "/var/lib/filebrowser/files";
+      description = ''
+        Path to the directory that should be exposed by File Browser.
+      '';
+    };
+
+    baseUrl = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "/files";
+      description = ''
+        Subpath to serve the web interface at. Useful in combination with a
+        reverse proxy.
+      '';
+    };
+
+    cacheDir = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = literalExpression "/var/cache/filebrowser";
+      description = "File cache directory. Disabled by default.";
+    };
+
+    tokenExpirationTime = mkOption {
+      type = types.str;
+      default = "2h";
+      example = "12h";
+      description = "User session timeout";
+    };
+
+    imageProcessors = mkOption {
+      type = types.int;
+      default = 4;
+      example = 2;
+      description = "Number of image processes.";
+    };
+
+    disableThumbnails = mkEnableOption "Disable image thumbnails.";
+    disablePreviewResize = mkEnableOption "Disable resize of image previews.";
+    disableCommandRunner = mkEnableOption "Disable the Command Runner feature.";
+    disableTypeDetectionByHeader = mkEnableOption
+      "Disable file type detection by reading file headers.";
+
+    user = mkOption {
+      type = types.str;
+      default = "filebrowser";
+      description = ''
+        If `services.filebrowser.group` is set, this must be set as well. Must
+        already exist.
+      '';
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "filebrowser";
+      description = ''
+        If `services.filebrowser.user` is set, this must be set as well. Must
+        already exist.
+      '';
+    };
+
+    openFirewall = mkEnableOption "Open the port in the firewall.";
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.filebrowser = {
+      description = "File Browser service";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment.HOME = "/var/lib/filebrowser";
+
+      serviceConfig = {
+        Type = "simple";
+        Restart = "on-failure";
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = "filebrowser";
+        BindPaths = optional (!(hasPrefix "/var/lib/filebrowser" cfg.rootDir)) cfg.rootDir;
+
+        DynamicUser = enableDynamicUser;
+
+        # Basic hardening
+        NoNewPrivileges = "yes";
+        PrivateTmp = "yes";
+        PrivateDevices = "yes";
+        DevicePolicy = "closed";
+        ProtectSystem = "strict";
+        ProtectHome = "tmpfs";
+        ProtectControlGroups = "yes";
+        ProtectKernelModules = "yes";
+        ProtectKernelTunables = "yes";
+        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";
+        RestrictNamespaces = "yes";
+        RestrictRealtime = "yes";
+        RestrictSUIDSGID = "yes";
+        MemoryDenyWriteExecute = "yes";
+        LockPersonality = "yes";
+
+        ExecStartPre = ''
+          ${pkgs.coreutils}/bin/mkdir -p ${toString cfg.rootDir}
+        '';
+
+        ExecStart = "${cfg.package}/bin/filebrowser --config ${configFile}";
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ christoph-heiss ];
+}
