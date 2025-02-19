From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/servo: init
Date: Wed, 19 Feb 2025 22:50:00 +0000
Message-ID: <383495.patch.f962ad853bf6@nixpkgs.nixlore.dev>
In-Reply-To: <383495@nixpkgs.nixlore.dev>
References: <383495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383495/commits/f962ad853bf67977e9eb4527287a7373c18c5147
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/servo.nix             | 28 ++++++++++++++++++++++++++++
 pkgs/by-name/se/servo/package.nix |  8 +++++++-
 3 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/servo.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 65fdf19f6fdc..bfb9940bd254 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -953,6 +953,7 @@ in {
   seatd = handleTest ./seatd.nix {};
   send = runTest ./send.nix;
   service-runner = handleTest ./service-runner.nix {};
+  servo = runTest ./servo.nix;
   shadps4 = runTest ./shadps4.nix;
   sftpgo = runTest ./sftpgo.nix;
   sfxr-qt = handleTest ./sfxr-qt.nix {};
diff --git a/nixos/tests/servo.nix b/nixos/tests/servo.nix
new file mode 100644
index 000000000000..090b1e5b28c4
--- /dev/null
+++ b/nixos/tests/servo.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+{
+  name = "servo";
+
+  meta.maintainers = with lib.maintainers; [ hexa ];
+
+  nodes.machine = {
+    imports = [ ./common/x11.nix ];
+
+    environment.systemPackages = with pkgs; [ servo ];
+  };
+
+  enableOCR = true;
+
+  testScript = ''
+    machine.wait_for_x()
+
+    with subtest("Wait until Servo has finished loading the Valgrind docs page"):
+      machine.execute("xterm -e 'servo file://${pkgs.valgrind.doc}/share/doc/valgrind/html/index.html' >&2 &");
+      machine.wait_for_window("Valgrind")
+      machine.wait_for_text("Quick Start Guide")
+  '';
+
+}
diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index 4aa2f6733747..230437090a66 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -36,6 +36,9 @@
   vulkan-loader,
   wayland,
   xorg,
+
+  # tests
+  nixosTests,
 }:
 
 let
@@ -143,7 +146,10 @@ rustPlatform.buildRustPackage {
       --prefix LD_LIBRARY_PATH : ${runtimePaths}
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    updateScript = ./update.sh;
+    tests = { inherit (nixosTests) servo; };
+  };
 
   meta = {
     description = "The embeddable, independent, memory-safe, modular, parallel web rendering engine";
