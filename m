From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] bitcraze-udev-rules: init at 0.1.23
Date: Fri, 04 Oct 2024 11:50:55 +0000
Message-ID: <346413.patch.972b54fbbb42@nixpkgs.nixlore.dev>
In-Reply-To: <346413@nixpkgs.nixlore.dev>
References: <346413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346413/commits/972b54fbbb42be0fd69b1d6d68eb578058801dab
X-GitHub-Login: vBruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bi/bitcraze-udev-rules/99-bitcraze.rules  |  6 ++++
 .../bi/bitcraze-udev-rules/package.nix        | 31 +++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/bi/bitcraze-udev-rules/99-bitcraze.rules
 create mode 100644 pkgs/by-name/bi/bitcraze-udev-rules/package.nix

diff --git a/pkgs/by-name/bi/bitcraze-udev-rules/99-bitcraze.rules b/pkgs/by-name/bi/bitcraze-udev-rules/99-bitcraze.rules
new file mode 100644
index 000000000000..3b4bb7617b46
--- /dev/null
+++ b/pkgs/by-name/bi/bitcraze-udev-rules/99-bitcraze.rules
@@ -0,0 +1,6 @@
+# Crazyradio (normal operation)
+SUBSYSTEM=="usb", ATTRS{idVendor}=="1915", ATTRS{idProduct}=="7777", MODE="0664", GROUP="plugdev"
+# Bootloader
+SUBSYSTEM=="usb", ATTRS{idVendor}=="1915", ATTRS{idProduct}=="0101", MODE="0664", GROUP="plugdev"
+# Crazyflie (over USB)
+SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="5740", MODE="0664", GROUP="plugdev"
diff --git a/pkgs/by-name/bi/bitcraze-udev-rules/package.nix b/pkgs/by-name/bi/bitcraze-udev-rules/package.nix
new file mode 100644
index 000000000000..485d4dca6bad
--- /dev/null
+++ b/pkgs/by-name/bi/bitcraze-udev-rules/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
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
+    maintainers = with maintainers; [
+      vbruegge
+      stargate01
+    ];
+    platforms = platforms.linux;
+    homepage = "https://github.com/bitcraze/crazyflie-lib-python/blob/master/docs/installation/usb_permissions.md";
+  };
+}
