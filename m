From: =?utf-8?q?Manuel_B=C3=A4renz?= <mbaerenz@heilmannsoftware.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add keyboardio keyboard support
Date: Fri, 27 Sep 2024 15:24:54 +0000
Message-ID: <344905.patch.0dd70b8b6e72@nixpkgs.nixlore.dev>
In-Reply-To: <344905@nixpkgs.nixlore.dev>
References: <344905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344905/commits/0dd70b8b6e72d8671733edcccdb264331e7834ec
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/hardware/keyboard/keyboardio.nix  | 24 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 .../ke/keyboardio-udev-rules/keyboardio.rules |  6 +++++
 .../ke/keyboardio-udev-rules/package.nix      | 24 +++++++++++++++++++
 4 files changed, 55 insertions(+)
 create mode 100644 nixos/modules/hardware/keyboard/keyboardio.nix
 create mode 100644 pkgs/by-name/ke/keyboardio-udev-rules/keyboardio.rules
 create mode 100644 pkgs/by-name/ke/keyboardio-udev-rules/package.nix

diff --git a/nixos/modules/hardware/keyboard/keyboardio.nix b/nixos/modules/hardware/keyboard/keyboardio.nix
new file mode 100644
index 000000000000..6e3d8640b75c
--- /dev/null
+++ b/nixos/modules/hardware/keyboard/keyboardio.nix
@@ -0,0 +1,24 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.hardware.keyboard.keyboardio;
+  inherit (lib) mkEnableOption mkIf mdDoc;
+
+in
+{
+  options.hardware.keyboard.keyboardio = {
+    enable = mkEnableOption ''
+      udev rules for keyboards from Keyboardio like the Model 100 or the Atreus.
+      You need it when you want to flash a new configuration on the keyboard
+      or use their live training in the browser.
+      You may want to install the chrysalis package.
+    '';
+  };
+
+  config = mkIf cfg.enable { services.udev.packages = [ pkgs.keyboardio-udev-rules ]; };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index efa81f833fb5..5905d5c6a296 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -73,6 +73,7 @@
   ./hardware/infiniband.nix
   ./hardware/inputmodule.nix
   ./hardware/iosched.nix
+  ./hardware/keyboard/keyboardio.nix
   ./hardware/keyboard/qmk.nix
   ./hardware/keyboard/teck.nix
   ./hardware/keyboard/uhk.nix
diff --git a/pkgs/by-name/ke/keyboardio-udev-rules/keyboardio.rules b/pkgs/by-name/ke/keyboardio-udev-rules/keyboardio.rules
new file mode 100644
index 000000000000..7f13fa3a1234
--- /dev/null
+++ b/pkgs/by-name/ke/keyboardio-udev-rules/keyboardio.rules
@@ -0,0 +1,6 @@
+SUBSYSTEMS=="usb", ATTRS{idVendor}=="1209", ATTRS{idProduct}=="2301", SYMLINK+="Model01",  ENV{ID_MM_DEVICE_IGNORE}="1", ENV{ID_MM_CANDIDATE}="0", TAG+="uaccess", TAG+="seat"
+SUBSYSTEMS=="usb", ATTRS{idVendor}=="1209", ATTRS{idProduct}=="2300", SYMLINK+="Model01",  ENV{ID_MM_DEVICE_IGNORE}="1", ENV{ID_MM_CANDIDATE}="0", TAG+="uaccess", TAG+="seat"
+SUBSYSTEMS=="usb", ATTRS{idVendor}=="3496", ATTRS{idProduct}=="0006", SYMLINK+="Model100",  ENV{ID_MM_DEVICE_IGNORE}="1", ENV{ID_MM_CANDIDATE}="0", TAG+="uaccess", TAG+="seat"
+SUBSYSTEMS=="usb", ATTRS{idVendor}=="3496", ATTRS{idProduct}=="0005", SYMLINK+="Model100",  ENV{ID_MM_DEVICE_IGNORE}="1", ENV{ID_MM_CANDIDATE}="0", TAG+="uaccess", TAG+="seat"
+SUBSYSTEMS=="usb", ATTRS{idVendor}=="1209", ATTRS{idProduct}=="2303", SYMLINK+="Atreus",  ENV{ID_MM_DEVICE_IGNORE}="1", ENV{ID_MM_CANDIDATE}="0", TAG+="uaccess", TAG+="seat"
+SUBSYSTEMS=="usb", ATTRS{idVendor}=="1209", ATTRS{idProduct}=="2302", SYMLINK+="Atreus",  ENV{ID_MM_DEVICE_IGNORE}="1", ENV{ID_MM_CANDIDATE}="0", TAG+="uaccess", TAG+="seat"
diff --git a/pkgs/by-name/ke/keyboardio-udev-rules/package.nix b/pkgs/by-name/ke/keyboardio-udev-rules/package.nix
new file mode 100644
index 000000000000..9d81fa660a63
--- /dev/null
+++ b/pkgs/by-name/ke/keyboardio-udev-rules/package.nix
@@ -0,0 +1,24 @@
+{ lib, stdenv }:
+
+stdenv.mkDerivation rec {
+  pname = "keyboardio-udev-rules";
+  version = "unstable-2024-05-24";
+
+  # Source: https://github.com/keyboardio/Chrysalis/blob/6796adab2ec3ece9f9801c2a79593969f2882b99/src/renderer/screens/Help/Connection.js#L22
+  # Also, when starting Chrysalis without these rules enabled, it will say which rules should be installed.
+  src = [ ./keyboardio.rules ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    install -Dpm644 $src $out/lib/udev/rules.d/50-keyboardio.rules
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/keyboardio/Chrysalis/";
+    description = "udev rules that give the user permission to communicate with Keyboardio keyboards";
+    platforms = platforms.linux;
+    license = "unknown";
+    maintainers = with maintainers; [ turion ];
+  };
+}
