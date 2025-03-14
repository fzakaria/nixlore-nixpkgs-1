From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] nixosTests.xpadneo: migrate to runTest
Date: Fri, 14 Mar 2025 22:39:52 +0000
Message-ID: <389964.patch.6a13f858bd8d@nixpkgs.nixlore.dev>
In-Reply-To: <389964@nixpkgs.nixlore.dev>
References: <389964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389964/commits/6a13f858bd8d8f3ea078ee3b4d37a0b821381ba6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/xpadneo.nix   | 34 ++++++++++++++++------------------
 2 files changed, 17 insertions(+), 19 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0777f5a7b9cf..21ef7545a853 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1291,7 +1291,7 @@ in {
   xfce-wayland = handleTest ./xfce-wayland.nix {};
   xmonad = handleTest ./xmonad.nix {};
   xmonad-xdg-autostart = handleTest ./xmonad-xdg-autostart.nix {};
-  xpadneo = handleTest ./xpadneo.nix {};
+  xpadneo = runTest ./xpadneo.nix;
   xrdp = runTest ./xrdp.nix;
   xrdp-with-audio-pulseaudio = runTest ./xrdp-with-audio-pulseaudio.nix;
   xscreensaver = handleTest ./xscreensaver.nix {};
diff --git a/nixos/tests/xpadneo.nix b/nixos/tests/xpadneo.nix
index 20ddf4c9d048..4c639a986128 100644
--- a/nixos/tests/xpadneo.nix
+++ b/nixos/tests/xpadneo.nix
@@ -1,21 +1,19 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-  {
-    name = "xpadneo";
-    meta.maintainers = with lib.maintainers; [ kira-bruneau ];
+{ lib, pkgs, ... }:
+{
+  name = "xpadneo";
+  meta.maintainers = with lib.maintainers; [ kira-bruneau ];
 
-    nodes = {
-      machine = {
-        config.hardware.xpadneo.enable = true;
-      };
+  nodes = {
+    machine = {
+      config.hardware.xpadneo.enable = true;
     };
+  };
 
-    # This is just a sanity check to make sure the module was
-    # loaded. We'd have to find some way to mock an xbox controller if
-    # we wanted more in-depth testing.
-    testScript = ''
-      machine.start();
-      machine.succeed("modinfo hid_xpadneo | grep 'version:\s\+${pkgs.linuxPackages.xpadneo.version}'")
-    '';
-  }
-)
+  # This is just a sanity check to make sure the module was
+  # loaded. We'd have to find some way to mock an xbox controller if
+  # we wanted more in-depth testing.
+  testScript = ''
+    machine.start();
+    machine.succeed("modinfo hid_xpadneo | grep 'version:\s\+${pkgs.linuxPackages.xpadneo.version}'")
+  '';
+}
