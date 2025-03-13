From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] nixosTests.audiobookshelf: migrate to runTest
Date: Thu, 13 Mar 2025 22:59:09 +0000
Message-ID: <389675.patch.add74983e724@nixpkgs.nixlore.dev>
In-Reply-To: <389675@nixpkgs.nixlore.dev>
References: <389675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389675/commits/add74983e724bbe69e2c8f245d8b77c891cc3c7b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/all-tests.nix      |  2 +-
 nixos/tests/audiobookshelf.nix | 36 ++++++++++++++++------------------
 2 files changed, 18 insertions(+), 20 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index abb494371225..34fd7b62d25f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -182,7 +182,7 @@ in {
   atop = handleTest ./atop.nix {};
   atticd = runTest ./atticd.nix;
   atuin = runTest ./atuin.nix;
-  audiobookshelf = handleTest ./audiobookshelf.nix {};
+  audiobookshelf = runTest ./audiobookshelf.nix;
   auth-mysql = handleTest ./auth-mysql.nix {};
   authelia = handleTest ./authelia.nix {};
   auto-cpufreq = handleTest ./auto-cpufreq.nix {};
diff --git a/nixos/tests/audiobookshelf.nix b/nixos/tests/audiobookshelf.nix
index a4dce23abaf8..8e942f4dddef 100644
--- a/nixos/tests/audiobookshelf.nix
+++ b/nixos/tests/audiobookshelf.nix
@@ -1,22 +1,20 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-  {
-    name = "audiobookshelf";
-    meta.maintainers = with lib.maintainers; [ wietsedv ];
+{ lib, ... }:
+{
+  name = "audiobookshelf";
+  meta.maintainers = with lib.maintainers; [ wietsedv ];
 
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        services.audiobookshelf = {
-          enable = true;
-          port = 1234;
-        };
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.audiobookshelf = {
+        enable = true;
+        port = 1234;
       };
+    };
 
-    testScript = ''
-      machine.wait_for_unit("audiobookshelf.service")
-      machine.wait_for_open_port(1234)
-      machine.succeed("curl --fail http://localhost:1234/")
-    '';
-  }
-)
+  testScript = ''
+    machine.wait_for_unit("audiobookshelf.service")
+    machine.wait_for_open_port(1234)
+    machine.succeed("curl --fail http://localhost:1234/")
+  '';
+}
