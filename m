From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/bitcraze: init
Date: Fri, 04 Oct 2024 11:50:56 +0000
Message-ID: <346413.patch.b5ed246500ca@nixpkgs.nixlore.dev>
In-Reply-To: <346413@nixpkgs.nixlore.dev>
References: <346413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346413/commits/b5ed246500ca963de1c2cf42b791258fae5ceed0
X-GitHub-Login: vBruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/bitcraze.nix | 32 +++++++++++++++++++++++++++++
 nixos/modules/module-list.nix       |  1 +
 2 files changed, 33 insertions(+)
 create mode 100644 nixos/modules/hardware/bitcraze.nix

diff --git a/nixos/modules/hardware/bitcraze.nix b/nixos/modules/hardware/bitcraze.nix
new file mode 100644
index 000000000000..aa93fa13db34
--- /dev/null
+++ b/nixos/modules/hardware/bitcraze.nix
@@ -0,0 +1,32 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.hardware.bitcraze;
+in
+{
+  options.hardware.bitcraze = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Bitcraze Crazyflie udev rules and ensure 'plugdev' group exists.
+                This is a prerequisite to using Bitcraze Crazyflie devices without being root, since Bitcraze Crazyflie USB descriptors will be owned by plugdev through udev.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.udev.packages = [ pkgs.bitcraze-udev-rules ];
+    users.groups.plugdev = { };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    vbruegge
+    stargate01
+  ];
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0537dbf3ad1c..422b998f19c7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -49,6 +49,7 @@
   ./hardware/acpilight.nix
   ./hardware/all-firmware.nix
   ./hardware/apple-touchbar.nix
+  ./hardware/bitcraze.nix
   ./hardware/bladeRF.nix
   ./hardware/brillo.nix
   ./hardware/ckb-next.nix
