From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.tuxguitar: migrate to runTest
Date: Fri, 04 Apr 2025 11:56:31 +0000
Message-ID: <396010.patch.470a936f46fe@nixpkgs.nixlore.dev>
In-Reply-To: <396010@nixpkgs.nixlore.dev>
References: <396010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396010/commits/470a936f46fed1e6dd699fd286757592b3b5f95d
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/tuxguitar.nix | 46 ++++++++++++++++++---------------------
 2 files changed, 22 insertions(+), 26 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9ee7f01fef1b..0de678f814b1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1350,7 +1350,7 @@ in
   tuptime = handleTest ./tuptime.nix { };
   turbovnc-headless-server = handleTest ./turbovnc-headless-server.nix { };
   turn-rs = handleTest ./turn-rs.nix { };
-  tuxguitar = handleTest ./tuxguitar.nix { };
+  tuxguitar = runTest ./tuxguitar.nix;
   twingate = runTest ./twingate.nix;
   typesense = handleTest ./typesense.nix { };
   ucarp = handleTest ./ucarp.nix { };
diff --git a/nixos/tests/tuxguitar.nix b/nixos/tests/tuxguitar.nix
index e491f96a89ce..d0df7d5c5bb5 100644
--- a/nixos/tests/tuxguitar.nix
+++ b/nixos/tests/tuxguitar.nix
@@ -1,29 +1,25 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "tuxguitar";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ ];
-    };
+{ ... }:
+{
+  name = "tuxguitar";
+  meta.maintainers = [ ];
 
-    nodes.machine =
-      { config, pkgs, ... }:
-      {
-        imports = [
-          ./common/x11.nix
-        ];
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      imports = [
+        ./common/x11.nix
+      ];
 
-        services.xserver.enable = true;
+      services.xserver.enable = true;
 
-        environment.systemPackages = [ pkgs.tuxguitar ];
-      };
+      environment.systemPackages = [ pkgs.tuxguitar ];
+    };
 
-    testScript = ''
-      machine.wait_for_x()
-      machine.succeed("tuxguitar >&2 &")
-      machine.wait_for_window("TuxGuitar - Untitled.tg")
-      machine.sleep(1)
-      machine.screenshot("tuxguitar")
-    '';
-  }
-)
+  testScript = ''
+    machine.wait_for_x()
+    machine.succeed("tuxguitar >&2 &")
+    machine.wait_for_window("TuxGuitar - Untitled.tg")
+    machine.sleep(1)
+    machine.screenshot("tuxguitar")
+  '';
+}
