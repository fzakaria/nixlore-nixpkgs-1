From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] linuxPackages.systemtap: test kernel.function probe
Date: Tue, 26 Dec 2023 03:49:54 +0000
Message-ID: <276840.patch.1e6d7bb1daef@nixpkgs.nixlore.dev>
In-Reply-To: <276840@nixpkgs.nixlore.dev>
References: <276840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276840/commits/1e6d7bb1daefc0ca61cb993e78e9b141805971c4
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemtap.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/nixos/tests/systemtap.nix b/nixos/tests/systemtap.nix
index c68fae5e9087..5cd79d66e872 100644
--- a/nixos/tests/systemtap.nix
+++ b/nixos/tests/systemtap.nix
@@ -7,8 +7,8 @@ with pkgs.lib;
 
 let
   stapScript = pkgs.writeText "test.stp" ''
-    probe begin {
-      println("println works")
+    probe kernel.function("do_sys_poll") {
+      println("kernel function probe & println work")
       exit()
     }
   '';
@@ -32,19 +32,13 @@ let
             output = machine.succeed("stap ${stapScript} 2>&1")
 
         with subtest("Ensure that expected output from stap script is there"):
-            assert "println works\n" == output, "println works\n != " + output
+            assert "kernel function probe & println work\n" == output, "kernel function probe & println work\n != " + output
       '';
   }) args);
 
   ## TODO shared infra with ../kernel-generic.nix
   kernels = {
-    inherit (pkgs.linuxKernel.vanillaPackages)
-      linux_6_1 linux_6_6
-    ;
-    inherit (pkgs.linuxKernel.packages)
-      linux_rt_6_1 linux_6_1_hardened
-      linux_libre linux_testing
-    ;
+    inherit (pkgs.linuxKernel.packageAliases) linux_default linux_latest;
   };
 
 in mapAttrs (_: lP: testsForLinuxPackages lP) kernels // {
