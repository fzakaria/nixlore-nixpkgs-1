From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/tests/systemtap: rule out warnings
Date: Tue, 26 Dec 2023 03:49:50 +0000
Message-ID: <276840.patch.63838ceb6670@nixpkgs.nixlore.dev>
In-Reply-To: <276840@nixpkgs.nixlore.dev>
References: <276840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276840/commits/63838ceb6670cad1a1692faf0364ef8c6a62cd11
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemtap.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/systemtap.nix b/nixos/tests/systemtap.nix
index f9ac630c3e8a..3475801d12a5 100644
--- a/nixos/tests/systemtap.nix
+++ b/nixos/tests/systemtap.nix
@@ -6,6 +6,14 @@
 with pkgs.lib;
 
 let
+  stapScript = pkgs.writeText "test.stp" ''
+    probe begin {
+      println("println works")
+      exit()
+    }
+  '';
+
+  ## TODO shared infra with ../kernel-generic.nix
   testsForLinuxPackages = linuxPackages: (import ./make-test-python.nix ({ pkgs, ... }: {
     name = "kernel-${linuxPackages.kernel.version}";
     meta = with pkgs.lib.maintainers; {
@@ -20,13 +28,11 @@ let
 
     testScript =
       ''
-        print("SYSTEMTAP TESTS for ${linuxPackages.kernel.modDirVersion}")
-        machine.succeed("stap ${pkgs.writeText "test.stp" ''
-          probe begin {
-            println("hello world\n")
-            exit()
-          }
-        ''}")
+        with subtest("Capture stap ouput"):
+            output = machine.succeed("stap ${stapScript} 2>&1")
+
+        with subtest("Ensure that expected output from stap script is there"):
+            assert "println works\n" == output, "println works\n != " + output
       '';
   }) args);
   kernels = {
