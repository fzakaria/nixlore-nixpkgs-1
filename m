From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos/bitcraze: init
Date: Tue, 24 Oct 2023 12:48:21 +0000
Message-ID: <263132.patch.81f38bc2c3c8@nixpkgs.nixlore.dev>
In-Reply-To: <263132@nixpkgs.nixlore.dev>
References: <263132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263132/commits/81f38bc2c3c82e518a5f82e95a6a2c2939fb545b
X-GitHub-Login: vBruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/bitcraze.nix | 24 ++++++++++++++++++++++++
 nixos/modules/module-list.nix       |  1 +
 2 files changed, 25 insertions(+)
 create mode 100644 nixos/modules/hardware/bitcraze.nix

diff --git a/nixos/modules/hardware/bitcraze.nix b/nixos/modules/hardware/bitcraze.nix
new file mode 100644
index 000000000000..87a2b213d58d
--- /dev/null
+++ b/nixos/modules/hardware/bitcraze.nix
@@ -0,0 +1,24 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.hardware.bitcraze;
+in
+{
+  options.hardware.bitcraze = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Bitcraze Crazyflie udev rules and ensure 'plugdev' group exists.
+        This is a prerequisite to using Bitcraze Crazyflie devices without being root, since Bitcraze Crazyflie USB descriptors will be owned by plugdev through udev.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.udev.packages = [ pkgs.bitcraze-udev-rules ];
+    users.groups.plugdev = { };
+  };
+
+  meta.maintainers = with lib.maintainers; [ vbruegge stargate01 ];
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 47b262bf4d98..7ea61098a4ba 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -47,6 +47,7 @@
   ./config/zram.nix
   ./hardware/acpilight.nix
   ./hardware/all-firmware.nix
+  ./hardware/bitcraze.nix
   ./hardware/bladeRF.nix
   ./hardware/brillo.nix
   ./hardware/ckb-next.nix
