From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pixivfe: init
Date: Fri, 03 May 2024 05:47:17 +0000
Message-ID: <308720.patch.7ca9329720c3@nixpkgs.nixlore.dev>
In-Reply-To: <308720@nixpkgs.nixlore.dev>
References: <308720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308720/commits/7ca9329720c376e66ec507a155835ff9b745bfc9
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/pixivfe.nix   | 129 ++++++++++++++++++
 3 files changed, 132 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/pixivfe.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index bd37c9464421..c8cc765f973d 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -101,6 +101,8 @@
 
 - [autobrr](https://autobrr.com), a modern download automation tool for torrents and usenets. Available as [services.autobrr](#opt-services.autobrr.enable).
 
+- [PixivFE](https://codeberg.org/VnPower/PixivFE), a privacy respecting frontend for Pixiv, a website for illustrations and mangas. Available as [services.pixivfe](#opt-services.pixivfe.enable).
+
 - [agorakit](https://github.com/agorakit/agorakit), an organization tool for citizens' collectives. Available with [services.agorakit](options.html#opt-services.agorakit.enable).
 
 - [vivid](https://github.com/sharkdp/vivid), a generator for LS_COLOR. Available as [programs.vivid](#opt-programs.vivid.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index dd5b09d91610..03b2faa016ad 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1555,6 +1555,7 @@
   ./services/web-apps/photoprism.nix
   ./services/web-apps/pict-rs.nix
   ./services/web-apps/pingvin-share.nix
+  ./services/web-apps/pixivfe.nix
   ./services/web-apps/plantuml-server.nix
   ./services/web-apps/plausible.nix
   ./services/web-apps/porn-vault/default.nix
diff --git a/nixos/modules/services/web-apps/pixivfe.nix b/nixos/modules/services/web-apps/pixivfe.nix
new file mode 100644
index 000000000000..ecdb7c27e10b
--- /dev/null
+++ b/nixos/modules/services/web-apps/pixivfe.nix
@@ -0,0 +1,129 @@
+{
+  pkgs,
+  config,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.pixivfe;
+  settingsFormat = pkgs.formats.yaml { };
+in
+{
+  options.services.pixivfe = {
+    enable = lib.mkEnableOption "PixivFE, a privacy respecting frontend for Pixiv";
+
+    package = lib.mkPackageOption pkgs "pixivfe" { };
+
+    openFirewall = lib.mkEnableOption "open ports in the firewall needed for the daemon to function";
+
+    settings = lib.mkOption {
+      type = lib.types.nullOr (
+        lib.types.submodule {
+          freeformType = settingsFormat.type;
+        }
+      );
+      default = { };
+      example = lib.literalExpression ''
+        {
+          port = "8282";
+          token = "123456_AaBbccDDeeFFggHHIiJjkkllmMnnooPP";
+        };
+      '';
+      description = ''
+        Additional configuration for PixivFE, see
+        <https://pixivfe-docs.pages.dev/hosting/configuration-options/> for supported values.
+        For secrets use `EnvironmentFile` option instead.
+      '';
+    };
+
+    EnvironmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = lib.literalExpression "/run/secrets/environment";
+      description = ''
+        File containing environment variables to be passed to the PixivFE service.
+
+        See EnvironmentFile in {manpage}`systemd.exec(5)` for more information.
+      '';
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.openFirewall -> (cfg.settings ? port);
+        message = ''
+          `servires.pixivfe.settings.port` must be specified for NixOS to open a port.
+
+          See https://pixivfe-docs.pages.dev/hosting/configuration-options/ for more information.
+        '';
+      }
+      {
+        assertion = (cfg.EnvironmentFile == null) -> (cfg.settings ? port) || (cfg.settings ? unixSocket);
+        message = ''
+          `services.pixivfe.settings.port` or `services.pixivfe.settings.unixSocket` must be set for PixivFE to run.
+
+          See https://pixivfe-docs.pages.dev/hosting/configuration-options/ for more information.
+        '';
+      }
+      {
+        assertion = (cfg.EnvironmentFile == null) -> (cfg.settings ? token);
+        message = ''
+          `services.pixivfe.settings.token` or the setting's corresponding environment variable must be set for PixivFE to run.
+
+          See https://pixivfe-docs.pages.dev/hosting/configuration-options/ for more information.
+        '';
+      }
+    ];
+
+    systemd.services.pixivfe = {
+      description = "PixivFE, a privacy respecting frontend for Pixiv.";
+      documentation = [ "https://pixivfe-docs.pages.dev/" ];
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      serviceConfig =
+        {
+          inherit (cfg) EnvironmentFile;
+          ExecStart = lib.concatStringsSep " " [
+            (lib.getExe cfg.package)
+            "-config"
+            (settingsFormat.generate "config.yaml" cfg.settings)
+          ];
+          DynamicUser = true;
+
+          ### Hardening
+          NoNewPrivileges = true;
+          PrivateMounts = true;
+          PrivateTmp = true;
+          ProcSubset = "pid";
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = "@system-service";
+          UMask = "0077";
+        }
+        // lib.optionalAttrs
+          (cfg.EnvironmentFile != null || (cfg.settings ? port && cfg.settings.port <= 1024))
+          {
+            AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+            CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+          };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.settings.port ];
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ Guanran928 ];
+}
