From: =?utf-8?q?Thea_Sch=C3=B6bl?= <dev@theaninova.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hid-fanatecff: init module
Date: Mon, 01 Apr 2024 12:57:26 +0000
Message-ID: <300682.patch.6f7734435b07@nixpkgs.nixlore.dev>
In-Reply-To: <300682@nixpkgs.nixlore.dev>
References: <300682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300682/commits/6f7734435b07a0ba88aa649779a2d66f42acaefc
X-GitHub-Login: Theaninova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/hid-fanatecff.md       | 21 +++++++++++++++++
 nixos/modules/hardware/hid-fanatecff.nix      | 23 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 .../linux/hid-fanatecff/default.nix           |  8 +++----
 4 files changed, 49 insertions(+), 4 deletions(-)
 create mode 100644 nixos/modules/hardware/hid-fanatecff.md
 create mode 100644 nixos/modules/hardware/hid-fanatecff.nix

diff --git a/nixos/modules/hardware/hid-fanatecff.md b/nixos/modules/hardware/hid-fanatecff.md
new file mode 100644
index 000000000000..6cde48438884
--- /dev/null
+++ b/nixos/modules/hardware/hid-fanatecff.md
@@ -0,0 +1,21 @@
+# Fanatec Wheelbases {#module-hid-fanatecff}
+
+*Source:* {file}`modules/hardware/hid-fanatecff.nix`
+
+*Upstream documentation:* <https://github.com/gotzl/hid-fanatecff>
+
+`hid-fanatecff` is a kernel driver to support FANATEC input devices,
+in particular ForceFeedback of various wheel-bases.
+
+To enable `hid-fanatecff`, add the following to your
+{file}`configuration.nix`:
+```nix
+{
+  hardware.hid-fanatecff.enable = true;
+
+  # If you want to use Oversteer
+  users.YOUR_USERNAME.extraGroups = [ "games" ];
+  services.udev.packages = with pkgs; [ oversteer ];
+  environment.systemPackages = with pkgs; [ oversteer ];
+}
+```
diff --git a/nixos/modules/hardware/hid-fanatecff.nix b/nixos/modules/hardware/hid-fanatecff.nix
new file mode 100644
index 000000000000..5b43f919870a
--- /dev/null
+++ b/nixos/modules/hardware/hid-fanatecff.nix
@@ -0,0 +1,23 @@
+{ lib, config, ... }:
+
+let
+  cfg = config.hardware.hid-fanatecff;
+  kernelPackages = config.boot.kernelPackages;
+in
+{
+  options.hardware.hid-fanatecff.enable = lib.mkEnableOption "the Linux kernel drivers for Fanatec wheel bases";
+
+  config = lib.mkIf cfg.enable {
+    boot = {
+      extraModulePackages = [ kernelPackages.hid-fanatecff ];
+      kernelModules = [ "hid-fanatecf" ];
+    };
+    services.udev.packages = [ kernelPackages.hid-fanatecff ];
+    users.groups.games = { };
+  };
+
+  meta = {
+    doc = ./hid-fanatecff.md;
+    maintainers = with lib.maintainers; [ theaninova ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2a2556104731..a1e54204ff58 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -67,6 +67,7 @@
   ./hardware/glasgow.nix
   ./hardware/gpgsmartcards.nix
   ./hardware/hackrf.nix
+  ./hardware/hid-fanatecff.nix
   ./hardware/i2c.nix
   ./hardware/infiniband.nix
   ./hardware/keyboard/qmk.nix
diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
index a962b07681a4..a82a9e99b09f 100644
--- a/pkgs/os-specific/linux/hid-fanatecff/default.nix
+++ b/pkgs/os-specific/linux/hid-fanatecff/default.nix
@@ -48,12 +48,12 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Driver to support FANATEC input devices, in particular ForceFeedback of various wheel-bases";
     homepage = "https://github.com/gotzl/hid-fanatecff";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ theaninova ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ theaninova ];
+    platforms = lib.platforms.linux;
     broken = stdenv.isAarch64;
   };
 }
