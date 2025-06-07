From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/35] nixosTests.chrony-ptp: handleTest -> runTest
Date: Sat, 07 Jun 2025 10:25:02 +0000
Message-ID: <414711.patch.950a25abb6b1@nixpkgs.nixlore.dev>
In-Reply-To: <414711@nixpkgs.nixlore.dev>
References: <414711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414711/commits/950a25abb6b14be1582b3c547350acd342b8ab2e
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix  |  2 +-
 nixos/tests/chrony-ptp.nix | 44 ++++++++++++++++----------------------
 2 files changed, 19 insertions(+), 27 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 97b5eb9f3ca4..1d31318a6dc3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -312,7 +312,7 @@ in
   chromadb = runTest ./chromadb.nix;
   chromium = (handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./chromium.nix { }).stable or { };
   chrony = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./chrony.nix;
-  chrony-ptp = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./chrony-ptp.nix { };
+  chrony-ptp = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./chrony-ptp.nix;
   cinnamon = runTest ./cinnamon.nix;
   cinnamon-wayland = runTest ./cinnamon-wayland.nix;
   cjdns = runTest ./cjdns.nix;
diff --git a/nixos/tests/chrony-ptp.nix b/nixos/tests/chrony-ptp.nix
index f4e23e61b0a3..d4ecc4e9e9c9 100644
--- a/nixos/tests/chrony-ptp.nix
+++ b/nixos/tests/chrony-ptp.nix
@@ -1,32 +1,24 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-  {
-    name = "chrony-ptp";
+{ lib, ... }:
+{
+  name = "chrony-ptp";
 
-    meta = {
-      maintainers = with lib.maintainers; [ gkleen ];
-    };
+  meta.maintainers = with lib.maintainers; [ gkleen ];
 
-    nodes = {
-      qemuGuest =
-        { lib, ... }:
-        {
-          boot.kernelModules = [ "ptp_kvm" ];
+  nodes.qemuGuest = {
+    boot.kernelModules = [ "ptp_kvm" ];
 
-          services.chrony = {
-            enable = true;
-            extraConfig = ''
-              refclock PHC /dev/ptp_kvm poll 2 dpoll -2 offset 0 stratum 3
-            '';
-          };
-        };
+    services.chrony = {
+      enable = true;
+      extraConfig = ''
+        refclock PHC /dev/ptp_kvm poll 2 dpoll -2 offset 0 stratum 3
+      '';
     };
+  };
 
-    testScript = ''
-      start_all()
+  testScript = ''
+    start_all()
 
-      qemuGuest.wait_for_unit('multi-user.target')
-      qemuGuest.succeed('systemctl is-active chronyd.service')
-    '';
-  }
-)
+    qemuGuest.wait_for_unit('multi-user.target')
+    qemuGuest.succeed('systemctl is-active chronyd.service')
+  '';
+}
