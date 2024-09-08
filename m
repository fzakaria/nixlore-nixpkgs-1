From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] nixos/tests/mutable-users: use specialisations instead of multiple machines
Date: Sun, 08 Sep 2024 05:30:20 +0000
Message-ID: <340445.patch.cc536b4cb869@nixpkgs.nixlore.dev>
In-Reply-To: <340445@nixpkgs.nixlore.dev>
References: <340445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340445/commits/cc536b4cb8692a56f617f929eb6c4dfd1ad5c4bf
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mutable-users.nix | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/nixos/tests/mutable-users.nix b/nixos/tests/mutable-users.nix
index ebe32e6487ef..ef83923f3e23 100644
--- a/nixos/tests/mutable-users.nix
+++ b/nixos/tests/mutable-users.nix
@@ -7,19 +7,19 @@ import ./make-test-python.nix ({ pkgs, ...} : {
   };
 
   nodes = {
-    machine = { ... }: {
-      users.mutableUsers = false;
-    };
-    mutable = { ... }: {
-      users.mutableUsers = true;
-      users.users.dry-test.isNormalUser = true;
+    machine = {
+      specialisation.immutable.configuration = {
+        users.mutableUsers = false;
+      };
+
+      specialisation.mutable.configuration = {
+        users.mutableUsers = true;
+        users.users.dry-test.isNormalUser = true;
+      };
     };
   };
 
-  testScript = {nodes, ...}: let
-    immutableSystem = nodes.machine.config.system.build.toplevel;
-    mutableSystem = nodes.mutable.config.system.build.toplevel;
-  in ''
+  testScript = ''
     machine.start()
     machine.wait_for_unit("default.target")
 
@@ -30,7 +30,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
         machine.succeed("sudo useradd foobar")
         assert "foobar" in machine.succeed("cat /etc/passwd")
         machine.succeed(
-            "${immutableSystem}/bin/switch-to-configuration test"
+            "/run/booted-system/specialisation/immutable/bin/switch-to-configuration test"
         )
         assert "foobar" not in machine.succeed("cat /etc/passwd")
 
@@ -39,7 +39,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
     with subtest("Password is wrapped in mutable mode"):
         assert "/run/current-system/" in machine.succeed("which passwd")
         machine.succeed(
-            "${mutableSystem}/bin/switch-to-configuration test"
+            "/run/booted-system/specialisation/mutable/bin/switch-to-configuration test"
         )
         assert "/run/wrappers/" in machine.succeed("which passwd")
 
@@ -63,7 +63,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
             expected_hashes[file] = machine.succeed(f"sha256sum {file}")
             expected_stats[file] = machine.succeed(f"stat {file}")
 
-        machine.succeed("/run/current-system/bin/switch-to-configuration dry-activate")
+        machine.succeed("/run/booted-system/specialisation/mutable/bin/switch-to-configuration dry-activate")
 
         machine.fail('test -e /home/dry-test')  # home was not recreated
         for file in files_to_check:
