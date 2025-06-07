From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/35] nixosTests.chrony: handleTest -> runTest
Date: Sat, 07 Jun 2025 10:25:01 +0000
Message-ID: <414711.patch.4f26991b9f5d@nixpkgs.nixlore.dev>
In-Reply-To: <414711@nixpkgs.nixlore.dev>
References: <414711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414711/commits/4f26991b9f5dbb5eb71a13275f3b353089bf2c73
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/chrony.nix    | 42 +++++++++++++++++----------------------
 2 files changed, 19 insertions(+), 25 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6ca347f8bc31..97b5eb9f3ca4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -311,7 +311,7 @@ in
   charliecloud = runTest ./charliecloud.nix;
   chromadb = runTest ./chromadb.nix;
   chromium = (handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./chromium.nix { }).stable or { };
-  chrony = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./chrony.nix { };
+  chrony = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./chrony.nix;
   chrony-ptp = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./chrony-ptp.nix { };
   cinnamon = runTest ./cinnamon.nix;
   cinnamon-wayland = runTest ./cinnamon-wayland.nix;
diff --git a/nixos/tests/chrony.nix b/nixos/tests/chrony.nix
index 88c75d5648d0..99722d76bbbe 100644
--- a/nixos/tests/chrony.nix
+++ b/nixos/tests/chrony.nix
@@ -1,29 +1,23 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-  {
-    name = "chrony";
+{ lib, ... }:
+{
+  name = "chrony";
 
-    meta = {
-      maintainers = with lib.maintainers; [ fpletz ];
-    };
+  meta.maintainers = with lib.maintainers; [ fpletz ];
 
-    nodes = {
-      machine = {
-        services.chrony.enable = true;
+  nodes.machine = {
+    services.chrony.enable = true;
 
-        specialisation.hardened.configuration = {
-          services.chrony.enableMemoryLocking = true;
-        };
-      };
+    specialisation.hardened.configuration = {
+      services.chrony.enableMemoryLocking = true;
     };
+  };
 
-    testScript = ''
-      machine.start()
-      machine.wait_for_unit('multi-user.target')
-      machine.succeed('systemctl is-active chronyd.service')
-      machine.succeed('/run/booted-system/specialisation/hardened/bin/switch-to-configuration test')
-      machine.succeed('systemctl restart chronyd.service')
-      machine.wait_for_unit('chronyd.service')
-    '';
-  }
-)
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit('multi-user.target')
+    machine.succeed('systemctl is-active chronyd.service')
+    machine.succeed('/run/booted-system/specialisation/hardened/bin/switch-to-configuration test')
+    machine.succeed('systemctl restart chronyd.service')
+    machine.wait_for_unit('chronyd.service')
+  '';
+}
