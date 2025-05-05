From: "Benedikt Rips" <benedikt.rips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bt-dualboot: init module
Date: Mon, 05 May 2025 20:03:32 +0000
Message-ID: <404468.patch.f72484a98336@nixpkgs.nixlore.dev>
In-Reply-To: <404468@nixpkgs.nixlore.dev>
References: <404468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404468/commits/f72484a983364571937d3716f8aed8c42946301d
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/misc/bt-dualboot.nix   | 99 +++++++++++++++++++
 3 files changed, 102 insertions(+)
 create mode 100644 nixos/modules/services/misc/bt-dualboot.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 00d22c04cd1e..a517e5678111 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -36,6 +36,8 @@
 
 - [Komodo Periphery](https://github.com/moghtech/komodo), a multi-server Docker and Git deployment agent by Komodo. Available as [services.komodo-periphery](#opt-services.komodo-periphery.enable).
 
+- [bt-dualboot](https://github.com/x2es/bt-dualboot), a tool for copying Bluetooth pairing keys from Linux to Windows on dualboot systems. Available as [services.bt-dualboot](#opt-services.bt-dualboot.enable).
+
 - [Shoko](https://shokoanime.com), an anime management system. Available as [services.shoko](#opt-services.shoko.enable).
 
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ad943c98fc9b..10cd817f569e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -819,6 +819,7 @@
   ./services/misc/bees.nix
   ./services/misc/bepasty.nix
   ./services/misc/blenderfarm.nix
+  ./services/misc/bt-dualboot.nix
   ./services/misc/calibre-server.nix
   ./services/misc/canto-daemon.nix
   ./services/misc/cfdyndns.nix
diff --git a/nixos/modules/services/misc/bt-dualboot.nix b/nixos/modules/services/misc/bt-dualboot.nix
new file mode 100644
index 000000000000..9834e852b12c
--- /dev/null
+++ b/nixos/modules/services/misc/bt-dualboot.nix
@@ -0,0 +1,99 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.bt-dualboot;
+
+  escapedMountPoint = lib.pipe cfg.mountPoint [
+    lib.strings.normalizePath
+    (lib.removePrefix "/")
+    (lib.removeSuffix "/")
+    (builtins.replaceStrings [ "/" ] [ "-" ])
+  ];
+
+in
+{
+
+  meta.maintainers = [ lib.maintainers.bmrips ];
+
+  options.services.bt-dualboot = {
+    enable = lib.mkEnableOption "{command}`bt-dualboot`";
+    package = lib.mkPackageOption pkgs "bt-dualboot" { };
+    mountPoint = lib.mkOption {
+      type = with lib.types; nullOr str;
+      default = null;
+      example = "/mnt";
+      description = ''
+        The mount point of the Windows data partition. By default,
+        {command}`bt-dualboot` will recognize and use mount Windows partitions
+        automatically.
+      '';
+    };
+    registryBackups = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to backup the Windows Registry before modifying it.
+        '';
+      };
+      retentionPeriod = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        example = "4 weeks";
+        description = ''
+          For how long the registry backups are retained.
+
+          Values have to be formatted according to the 'age' field of {manpage}`tmpfiles.d(5)`.
+          Set it to `null` to retain backups forever.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    assertions = [
+      {
+        assertion = config.services.hardware.bluetooth.enable;
+        message = ''
+          services.bt-dualboot: `services.hardware.bluetooth` has to be enabled
+          since otherwise, there are no bluetooth pairing keys to be synced.
+        '';
+      }
+    ];
+
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.bt-dualboot = {
+      description = "Copy bluetooth pairing keys to Windows before shutdown";
+      wantedBy = [ "multi-user.target" ];
+
+      # Use `RemainAfterExit` and `ExecStop` to run on shutdown
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        ExecStop =
+          "${pkgs.bt-dualboot}/bin/bt-dualboot --sync-all"
+          + (if cfg.registryBackups.enable then " --backup" else " --no-backup")
+          + lib.optionalString (cfg.mountPoint != null) " --win ${cfg.mountPoint}";
+      };
+    }
+    // lib.optionalAttrs (cfg.mountPoint != null) {
+      requires = [ "${escapedMountPoint}.mount" ];
+      after = [ "${escapedMountPoint}.mount" ];
+    };
+
+    systemd.tmpfiles.settings.bt-dualboot."/var/backup/bt-dualboot/".e.age =
+      let
+        backups = cfg.registryBackups;
+      in
+      lib.mkIf (backups.enable && backups.retentionPeriod != null) backups.retentionPeriod;
+
+  };
+
+}
