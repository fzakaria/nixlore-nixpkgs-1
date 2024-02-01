From: "yakrobat" <yakrobat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] nixos/xppen: init module
Date: Thu, 01 Feb 2024 22:51:52 +0000
Message-ID: <285660.patch.f5c968113119@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/f5c9681131195e48b544ae055bac4a9e4c1c083e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix    |  1 +
 nixos/modules/programs/xppen.nix | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 nixos/modules/programs/xppen.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0eb88e7874f6..b5647f775b62 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -286,6 +286,7 @@
   ./programs/xfconf.nix
   ./programs/xfs_quota.nix
   ./programs/xonsh.nix
+  ./programs/xppen.nix
   ./programs/xss-lock.nix
   ./programs/xwayland.nix
   ./programs/yabar.nix
diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
new file mode 100644
index 000000000000..e5f7d7d7d260
--- /dev/null
+++ b/nixos/modules/programs/xppen.nix
@@ -0,0 +1,20 @@
+{ config, lib, pkgs, ... }:
+
+with lib; let
+  cfg = config.programs.xppen;
+in
+
+{
+  options.programs.xppen = {
+    enable = mkEnableOption (lib.mdDoc "XPPen PenTablet application");
+    package = mkPackageOption pkgs "xppen" { };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [
+      cfg.package
+    ];
+
+    services.udev.packages = [ cfg.package ];
+  };
+}
