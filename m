From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/obs-studio: init
Date: Mon, 22 Jan 2024 13:34:57 +0000
Message-ID: <282903.patch.8f31caa723d8@nixpkgs.nixlore.dev>
In-Reply-To: <282903@nixpkgs.nixlore.dev>
References: <282903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282903/commits/8f31caa723d84ceb90d3b6ef080750df256a85f6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix         |  1 +
 nixos/modules/programs/obs-studio.nix | 47 +++++++++++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 nixos/modules/programs/obs-studio.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b31154b9624e..d5b26bb0a6b4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -230,6 +230,7 @@
   ./programs/npm.nix
   ./programs/ns-usbloader.nix
   ./programs/oblogout.nix
+  ./programs/obs-studio.nix
   ./programs/oddjobd.nix
   ./programs/openvpn3.nix
   ./programs/pantheon-tweaks.nix
diff --git a/nixos/modules/programs/obs-studio.nix b/nixos/modules/programs/obs-studio.nix
new file mode 100644
index 000000000000..c84ad6fa0fd9
--- /dev/null
+++ b/nixos/modules/programs/obs-studio.nix
@@ -0,0 +1,47 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.obs-studio;
+in
+{
+  options.programs.obs-studio = {
+    enable = mkEnableOption (lib.mdDoc "obs-studio");
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.obs-studio;
+      defaultText = literalExpression "pkgs.obs-studio";
+      description = lib.mdDoc ''
+        Which package to use for `obs-studio`.
+      '';
+    };
+
+    finalPackage = mkOption {
+      type = types.package;
+      visible = false;
+      readOnly = true;
+      description = "Resulting customized OBS Studio package.";
+    };
+
+    plugins = mkOption {
+      default = [ ];
+      example = literalExpression "[ pkgs.obs-studio-plugins.wlrobs ]";
+      description = "Optional OBS plugins.";
+      type = types.listOf types.package;
+    };
+  };
+
+  config = mkIf cfg.enable {
+    programs.obs-studio.finalPackage = pkgs.wrapOBS.override { obs-studio = cfg.package; } {
+      plugins = cfg.plugins;
+    };
+
+    environment.systemPackages = [
+      cfg.finalPackage
+    ];
+  };
+
+  meta.maintainers = with maintainers; [ GaetanLepage ];
+}
