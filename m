From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/eg25-manager: init
Date: Fri, 26 Jul 2024 20:20:50 +0000
Message-ID: <330260.patch.a61d4728e890@nixpkgs.nixlore.dev>
In-Reply-To: <330260@nixpkgs.nixlore.dev>
References: <330260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330260/commits/a61d4728e8903284688909db392b53a0d75b27ab
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/hardware/network/eg25-manager.nix | 27 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 2 files changed, 28 insertions(+)
 create mode 100644 nixos/modules/hardware/network/eg25-manager.nix

diff --git a/nixos/modules/hardware/network/eg25-manager.nix b/nixos/modules/hardware/network/eg25-manager.nix
new file mode 100644
index 000000000000..485c1da68f0a
--- /dev/null
+++ b/nixos/modules/hardware/network/eg25-manager.nix
@@ -0,0 +1,27 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib) mkEnableOption mkIf mkPackageOption;
+  cfg = config.services.eg25-manager;
+in
+{
+  options.services.eg25-manager = {
+    enable = mkEnableOption "Quectel EG25 modem manager service";
+
+    package = mkPackageOption pkgs "eg25-manager" { };
+  };
+  config = mkIf cfg.enable {
+    systemd.packages = [ cfg.package ];
+    services.udev.packages = [ cfg.package ];
+    systemd.services.eg25-manager.wantedBy = [ "multi-user.target" ];
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ Luflosi ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f97a6b47512c..106800608be9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -81,6 +81,7 @@
   ./hardware/mcelog.nix
   ./hardware/network/ath-user-regd.nix
   ./hardware/network/b43.nix
+  ./hardware/network/eg25-manager.nix
   ./hardware/network/intel-2200bg.nix
   ./hardware/new-lg4ff.nix
   ./hardware/nitrokey.nix
