From: "Albert Safin" <xzfcpw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/vtune: init module
Date: Sat, 27 Apr 2024 03:47:57 +0000
Message-ID: <307132.patch.4a32ac7311f2@nixpkgs.nixlore.dev>
In-Reply-To: <307132@nixpkgs.nixlore.dev>
References: <307132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132/commits/4a32ac7311f23d4a17f6f294d19e1df5afc4f90d
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/vtune.nix              | 74 +++++++++++++++++++
 3 files changed, 77 insertions(+)
 create mode 100644 nixos/modules/programs/vtune.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 3cc413fcac5e..366d4a81ad82 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -83,6 +83,8 @@
 
 - [Conduwuit](https://conduwuit.puppyirl.gay/), a federated chat server implementing the Matrix protocol, forked from Conduit. Available as [services.conduwuit](#opt-services.conduwuit.enable).
 
+- [Intel VTune Profiler](https://www.intel.com/content/www/us/en/developer/tools/oneapi/vtune-profiler.html), a performance analysis tool for x86-based machines. Available as [programs.vtune](#opt-programs.vtune.enable).
+
 - [Readeck](https://readeck.org/), a read-it later web-application. Available as [services.readeck](#opt-services.readeck.enable).
 
 - [Traccar](https://www.traccar.org/), a modern GPS Tracking Platform. Available as [services.traccar](#opt-services.traccar.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2367ba3ba7d7..eb0224fa18c1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -319,6 +319,7 @@
   ./programs/vim.nix
   ./programs/virt-manager.nix
   ./programs/vivid.nix
+  ./programs/vtune.nix
   ./programs/wavemon.nix
   ./programs/wayland/cardboard.nix
   ./programs/wayland/hyprlock.nix
diff --git a/nixos/modules/programs/vtune.nix b/nixos/modules/programs/vtune.nix
new file mode 100644
index 000000000000..9ace5cbc338f
--- /dev/null
+++ b/nixos/modules/programs/vtune.nix
@@ -0,0 +1,74 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    mkPackageOption
+    types
+    ;
+
+  cfg = config.programs.vtune;
+in
+{
+  options.programs.vtune = {
+    enable = mkEnableOption "VTune Profiler";
+
+    package = mkPackageOption pkgs "intel-oneapi-vtune" {
+      nullable = true;
+      extraDescription = ''
+        Set to `null` to install only the kernel module.
+      '';
+    };
+
+    modulePackage = mkOption {
+      type = types.nullOr types.package;
+      default = config.boot.kernelPackages.intel-vtune-sepdk.override {
+        intel-oneapi-vtune = config.programs.package or pkgs.intel-oneapi-vtune;
+      };
+      defaultText = ''
+        config.boot.kernelPackages.intel-vtune-sepdk.override {
+          intel-oneapi-vtune = config.programs.vtune.package or pkgs.intel-oneapi-vtune;
+        }
+      '';
+      example = "config.boot.kernelPackages.intel-vtune-sepdk";
+      description = ''
+        The package to use for the VTune Profiler kernel module.
+        Set to `null` to disable the kernel module.
+        An user should be in the `vtune` group to use the module.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable (mkMerge [
+    (mkIf (cfg.package != null) { environment.systemPackages = [ cfg.package ]; })
+
+    (mkIf (cfg.modulePackage != null) {
+      boot.extraModulePackages = [ cfg.modulePackage ];
+
+      environment.systemPackages = [ cfg.modulePackage ];
+
+      users.groups.vtune = { };
+
+      systemd.services.vtune-sep5 = {
+        description = "Load VTune SEP5 driver";
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          Type = "oneshot";
+          ExecStart = "${cfg.modulePackage}/bin/insmod-sep --load-in-tree-driver";
+          ExecStop = "${cfg.modulePackage}/bin/rmmod-sep";
+          RemainAfterExit = true;
+        };
+      };
+    })
+  ]);
+
+  meta.maintainers = [ lib.maintainers.xzfc ];
+}
