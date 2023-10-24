From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] bitcraze-udev-rules: init at 0.1.23
Date: Tue, 24 Oct 2023 12:48:20 +0000
Message-ID: <263132.patch.7a763538afa1@nixpkgs.nixlore.dev>
In-Reply-To: <263132@nixpkgs.nixlore.dev>
References: <263132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263132/commits/7a763538afa142e7ea981ca656132bcd0e1b5d48
X-GitHub-Login: vBruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bitcraze-udev-rules/99-bitcraze.rules     |  6 +++++
 .../linux/bitcraze-udev-rules/default.nix     | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 32 insertions(+)
 create mode 100644 pkgs/os-specific/linux/bitcraze-udev-rules/99-bitcraze.rules
 create mode 100644 pkgs/os-specific/linux/bitcraze-udev-rules/default.nix

diff --git a/pkgs/os-specific/linux/bitcraze-udev-rules/99-bitcraze.rules b/pkgs/os-specific/linux/bitcraze-udev-rules/99-bitcraze.rules
new file mode 100644
index 000000000000..3b4bb7617b46
--- /dev/null
+++ b/pkgs/os-specific/linux/bitcraze-udev-rules/99-bitcraze.rules
@@ -0,0 +1,6 @@
+# Crazyradio (normal operation)
+SUBSYSTEM=="usb", ATTRS{idVendor}=="1915", ATTRS{idProduct}=="7777", MODE="0664", GROUP="plugdev"
+# Bootloader
+SUBSYSTEM=="usb", ATTRS{idVendor}=="1915", ATTRS{idProduct}=="0101", MODE="0664", GROUP="plugdev"
+# Crazyflie (over USB)
+SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="5740", MODE="0664", GROUP="plugdev"
diff --git a/pkgs/os-specific/linux/bitcraze-udev-rules/default.nix b/pkgs/os-specific/linux/bitcraze-udev-rules/default.nix
new file mode 100644
index 000000000000..80b6b6bffeb0
--- /dev/null
+++ b/pkgs/os-specific/linux/bitcraze-udev-rules/default.nix
@@ -0,0 +1,24 @@
+{ lib, stdenvNoCC, fetchurl }:
+
+stdenvNoCC.mkDerivation {
+  pname = "bitcraze-udev-rules";
+  version = "0.1.23";
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 ${./99-bitcraze.rules} $out/lib/udev/rules.d/99-bitcraze.rules
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Udev rules for Bitcraze Crazyflie";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ vbruegge stargate01 ];
+    platforms = platforms.linux;
+    homepage = "https://github.com/bitcraze/crazyflie-lib-python/blob/master/docs/installation/usb_permissions.md";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 637ef9e037b6..09e976c01405 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29097,6 +29097,8 @@ with pkgs;
   bibata-extra-cursors = callPackage ../data/icons/bibata-cursors/extra.nix { };
   bibata-cursors-translucent = callPackage ../data/icons/bibata-cursors/translucent.nix { };
 
+  bitcraze-udev-rules = callPackage ../os-specific/linux/bitcraze-udev-rules { };
+
   apple-cursor = callPackage ../data/icons/apple-cursor { };
 
   blackbird = callPackage ../data/themes/blackbird { };
