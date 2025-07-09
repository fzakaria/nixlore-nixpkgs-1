From: "ern775" <eren.demir2479090@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/omenrgb: init
Date: Wed, 09 Jul 2025 10:39:59 +0000
Message-ID: <423745.patch.6777671a8a95@nixpkgs.nixlore.dev>
In-Reply-To: <423745@nixpkgs.nixlore.dev>
References: <423745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423745/commits/6777671a8a95d7eec407fb91361a96fa01f1b086
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/omenrgb.nix | 39 ++++++++++++++++++++++++++++++
 nixos/modules/module-list.nix      |  1 +
 pkgs/top-level/linux-kernels.nix   |  6 +++++
 3 files changed, 46 insertions(+)
 create mode 100644 nixos/modules/hardware/omenrgb.nix

diff --git a/nixos/modules/hardware/omenrgb.nix b/nixos/modules/hardware/omenrgb.nix
new file mode 100644
index 000000000000..94244d4ce1a8
--- /dev/null
+++ b/nixos/modules/hardware/omenrgb.nix
@@ -0,0 +1,39 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+with lib;
+let
+  cfg = config.hardware.omenrgb;
+in
+{
+  options.hardware.omenrgb = {
+    enable = mkEnableOption "Keyboard backlight rgb controller for HP Omen Laptops";
+    package = mkPackageOption pkgs "omenrgb" { };
+  };
+
+  config = mkIf cfg.enable {
+    boot = {
+      extraModulePackages = with config.boot.kernelPackages; [ hp-omen-wmi ];
+      kernelModules = [ "hp-wmi" ];
+    };
+
+    services.udev.packages = [ cfg.package ];
+
+    environment = {
+      systemPackages = [
+        cfg.package
+        pkgs.gtk3
+      ];
+
+      variables = {
+        GSETTINGS_SCHEMA_DIR = "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}/glib-2.0/schemas";
+      };
+
+    };
+  };
+
+  meta.maintainers = pkgs.omenrgb.meta.maintainers;
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d0831c02e6d7..8860618c60e8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -92,6 +92,7 @@
   ./hardware/new-lg4ff.nix
   ./hardware/nfc-nci.nix
   ./hardware/nitrokey.nix
+  ./hardware/omenrgb.nix
   ./hardware/onlykey/default.nix
   ./hardware/openrazer.nix
   ./hardware/opentabletdriver.nix
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index d9949207ece9..7729e20c83fe 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -506,6 +506,12 @@ in
 
         openrazer = callPackage ../os-specific/linux/openrazer/driver.nix { };
 
+        hp-omen-wmi =
+          if lib.versionAtLeast kernel.version "6.15" then
+            callPackage ../os-specific/linux/hp-omen-wmi { }
+          else
+            null;
+
         ply = callPackage ../os-specific/linux/ply { };
 
         r8125 = callPackage ../os-specific/linux/r8125 { };
