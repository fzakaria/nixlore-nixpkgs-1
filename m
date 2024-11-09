From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/34] nixos/archivebox: init
Date: Sat, 09 Nov 2024 20:02:41 +0000
Message-ID: <354836.patch.d868e315fa43@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/d868e315fa43a977f7c28687730a12edabac3852
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/archivebox.nix  | 113 ++++++++++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/archivebox.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b91d90994fea..8cb8dacdfd6d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1429,6 +1429,7 @@
   ./services/web-apps/agorakit.nix
   ./services/web-apps/alps.nix
   ./services/web-apps/anuko-time-tracker.nix
+  ./services/web-apps/archivebox.nix
   ./services/web-apps/artalk.nix
   ./services/web-apps/audiobookshelf.nix
   ./services/web-apps/bluemap.nix
diff --git a/nixos/modules/services/web-apps/archivebox.nix b/nixos/modules/services/web-apps/archivebox.nix
new file mode 100644
index 000000000000..56ae6d9e8036
--- /dev/null
+++ b/nixos/modules/services/web-apps/archivebox.nix
@@ -0,0 +1,113 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.archivebox;
+
+  inherit (lib) mkOption types;
+in
+{
+  options.services.archivebox = {
+    enable = lib.mkEnableOption "ArchiveBox, open source self-hosted web archiving";
+
+    package = lib.mkPackageOption pkgs "archivebox" { };
+
+    settings = mkOption {
+      type =
+        with types;
+        submodule {
+          freeformType = attrsOf (
+            nullOr (oneOf [
+              bool
+              int
+              str
+            ])
+          );
+          options = { };
+        };
+      default = { };
+      description = ''
+        Configuration settings for ArchiveBox.
+
+        In version 0.8.0+ of ArchiveBox, the configuration was changed. Since ArchiveBox is now a plugin-based system, the configuration is no longer centralized.
+        Therefore, to find plugin settings, go to `archivebox/pkgs` in the [upstream git repo](https://github.com/ArchiveBox/ArchiveBox) to look for plugin settings,
+        or `archivebox/config/common.py` in the same repo for serverwide settings.
+
+        Settings here are named the same as their environment variables, for simplicity. There are more than the settings documented here, the ones here are needed for other functions in the module.
+      '';
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        An additional file with environment variables to load into the ArchiveBox service.
+        This should be used for secret variables, such as the `SECRET_KEY` and `ADMIN_PASSWORD`.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    # Needs a persistant user since it stores the archived data
+    users.users.archivebox = {
+      isSystemUser = true;
+      group = "archivebox";
+    };
+    users.groups.archivebox = { };
+
+    systemd.services.archivebox = {
+      after = [ "network.target" ];
+      serviceConfig = {
+        User = "archivebox";
+        Group = "archivebox";
+        StateDirectory = "archivebox";
+        Environment = lib.mapAttrsToList (k: v: "${k}=${v}") (
+          lib.filterAttrs (_: v: v != null) cfg.settings
+        );
+
+        ExecStartPre = "${lib.getExe cfg.package} install";
+        ExecStart = "${lib.getExe cfg.package} server";
+
+        # Hardening options
+        PrivateDevices = true;
+        PrivateIPC = true;
+        PrivateUsers = true;
+
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        RestrictRealtime = true;
+
+        LockPersonality = true;
+
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        SystemCallArchitectures = "native";
+
+        # These break Chromium-based extractors, so they are disabled.
+        MemoryDenyWriteExecute = false;
+        RestrictNamespaces = false;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ pyrox0 ];
+}
