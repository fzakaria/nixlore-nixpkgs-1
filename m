From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/26] nixosTests.archi: migrate to runTest
Date: Thu, 13 Mar 2025 22:59:05 +0000
Message-ID: <389675.patch.f13c50690f51@nixpkgs.nixlore.dev>
In-Reply-To: <389675@nixpkgs.nixlore.dev>
References: <389675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389675/commits/f13c50690f51dd792dbbeccbf9b6634e29270031
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/archi.nix     | 74 +++++++++++++++++++--------------------
 2 files changed, 37 insertions(+), 39 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e1d0a62997da..345b8f2baeae 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -174,7 +174,7 @@ in {
   appliance-repart-image = runTest ./appliance-repart-image.nix;
   appliance-repart-image-verity-store = runTest ./appliance-repart-image-verity-store.nix;
   apparmor = runTest ./apparmor;
-  archi = handleTest ./archi.nix {};
+  archi = runTest ./archi.nix;
   aria2 = handleTest ./aria2.nix {};
   armagetronad = handleTest ./armagetronad.nix {};
   artalk = runTest ./artalk.nix;
diff --git a/nixos/tests/archi.nix b/nixos/tests/archi.nix
index 387c4093a8bb..74cca03829c5 100644
--- a/nixos/tests/archi.nix
+++ b/nixos/tests/archi.nix
@@ -1,38 +1,36 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-  {
-    name = "archi";
-    meta.maintainers = with lib.maintainers; [ paumr ];
-
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        imports = [
-          ./common/x11.nix
-        ];
-
-        environment.systemPackages = with pkgs; [ archi ];
-      };
-
-    enableOCR = true;
-
-    testScript = ''
-      machine.wait_for_x()
-
-      with subtest("createEmptyModel via CLI"):
-           machine.succeed("Archi -application com.archimatetool.commandline.app -consoleLog -nosplash --createEmptyModel --saveModel smoke.archimate")
-           machine.copy_from_vm("smoke.archimate", "")
-
-      with subtest("UI smoketest"):
-           machine.succeed("DISPLAY=:0 Archi --createEmptyModel >&2 &")
-           machine.wait_for_window("Archi")
-
-           # wait till main UI is open
-           # since OCR seems to be buggy wait_for_text was replaced by sleep, issue: #302965
-           # machine.wait_for_text("Welcome to Archi")
-           machine.sleep(20)
-
-           machine.screenshot("welcome-screen")
-    '';
-  }
-)
+{ lib, ... }:
+{
+  name = "archi";
+  meta.maintainers = with lib.maintainers; [ paumr ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      imports = [
+        ./common/x11.nix
+      ];
+
+      environment.systemPackages = with pkgs; [ archi ];
+    };
+
+  enableOCR = true;
+
+  testScript = ''
+    machine.wait_for_x()
+
+    with subtest("createEmptyModel via CLI"):
+         machine.succeed("Archi -application com.archimatetool.commandline.app -consoleLog -nosplash --createEmptyModel --saveModel smoke.archimate")
+         machine.copy_from_vm("smoke.archimate", "")
+
+    with subtest("UI smoketest"):
+         machine.succeed("DISPLAY=:0 Archi --createEmptyModel >&2 &")
+         machine.wait_for_window("Archi")
+
+         # wait till main UI is open
+         # since OCR seems to be buggy wait_for_text was replaced by sleep, issue: #302965
+         # machine.wait_for_text("Welcome to Archi")
+         machine.sleep(20)
+
+         machine.screenshot("welcome-screen")
+  '';
+}
