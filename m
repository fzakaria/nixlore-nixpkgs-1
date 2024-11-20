From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hot-resize: init
Date: Wed, 20 Nov 2024 10:01:09 +0000
Message-ID: <357523.patch.63f92758b14a@nixpkgs.nixlore.dev>
In-Reply-To: <357523@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523/commits/63f92758b14a846aab1f8940cf35f3a623a20506
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |  1 +
 nixos/modules/services/system/hot-resize.nix | 89 ++++++++++++++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 nixos/modules/services/system/hot-resize.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 44c0d499e275..226f8a417c67 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1416,6 +1416,7 @@
   ./services/system/cloud-init.nix
   ./services/system/dbus.nix
   ./services/system/earlyoom.nix
+  ./services/system/hot-resize.nix
   ./services/system/kerberos/default.nix
   ./services/system/localtimed.nix
   ./services/system/nix-daemon.nix
diff --git a/nixos/modules/services/system/hot-resize.nix b/nixos/modules/services/system/hot-resize.nix
new file mode 100644
index 000000000000..d906838eb6c5
--- /dev/null
+++ b/nixos/modules/services/system/hot-resize.nix
@@ -0,0 +1,89 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+
+  cfg = config.services.hotResize;
+  devicesJson = builtins.toJSON (
+    map (dev: {
+      device = dev.device;
+      fs_type = dev.fsType;
+      mount_point = dev.mountPoint;
+    }) cfg.devices
+  );
+
+in
+
+{
+  options.services.hotResize = {
+    enable = lib.mkEnableOption "the hot resize service for filesystems";
+
+    package = lib.mkPackageOption pkgs "hot-resize" { };
+
+    devices = lib.mkOption {
+      type = lib.types.listOf (
+        lib.types.submodule {
+          options = {
+            device = lib.mkOption {
+              type = lib.types.str;
+              example = "/dev/sda1";
+              description = "Block device path to resize";
+            };
+            fsType = lib.mkOption {
+              type = lib.types.enum [
+                "ext4"
+                "xfs"
+                "btrfs"
+              ];
+              default = "ext4";
+              description = "Filesystem type (supported: ext4, xfs, btrfs)";
+            };
+            mountPoint = lib.mkOption {
+              type = lib.types.str;
+              example = "/";
+              description = "Mount point of the filesystem to resize";
+            };
+          };
+        }
+      );
+      default = [ ];
+      example = lib.literalExpression ''
+        [
+          {
+            device = "/dev/sda1";
+            fsType = "ext4";
+            mountPoint = "/";
+          }
+        ]
+      '';
+      description = "List of devices to monitor for resizing";
+    };
+
+    skipVerify = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Skip filesystem verification after resize";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.hotResize = {
+      description = "Hot resize service for filesystems";
+      wantedBy = [ "multi-user.target" ];
+      requires = [ "local-fs-pre.target" ];
+      after = [ "local-fs-pre.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = false;
+        ExecStart =
+          "${lib.getExe cfg.package}"
+          + " --devices '${devicesJson}'"
+          + lib.optionalString cfg.skipVerify " --skip-verify";
+      };
+    };
+  };
+}
