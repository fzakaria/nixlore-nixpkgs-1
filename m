From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.kernel-generic: avoid kernel aliases
Date: Thu, 02 Jan 2025 00:18:28 +0000
Message-ID: <370075.patch.573331367d96@nixpkgs.nixlore.dev>
In-Reply-To: <370075@nixpkgs.nixlore.dev>
References: <370075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370075/commits/573331367d96fb988b66737dcf249c8304f991f6
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem worth it to claim to have a test for kernels that aren't actually in `nixpkgs`.

Also, remove a top-level `with` statement and reshape the code to continue working.
---
 nixos/tests/kernel-generic.nix | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/nixos/tests/kernel-generic.nix b/nixos/tests/kernel-generic.nix
index de0f016dbcce..533db5b90ce3 100644
--- a/nixos/tests/kernel-generic.nix
+++ b/nixos/tests/kernel-generic.nix
@@ -4,8 +4,6 @@
   pkgs ? import ../.. { inherit system config; },
 }@args:
 
-with pkgs.lib;
-
 let
   testsForLinuxPackages =
     linuxPackages:
@@ -13,13 +11,7 @@ let
       { pkgs, ... }:
       {
         name = "kernel-${linuxPackages.kernel.version}";
-        meta = with pkgs.lib.maintainers; {
-          maintainers = [
-            nequissimus
-            atemu
-            ma27
-          ];
-        };
+        meta = { inherit maintainers; };
 
         nodes.machine =
           { ... }:
@@ -33,7 +25,11 @@ let
         '';
       }
     ) args);
-  kernels = pkgs.linuxKernel.vanillaPackages // {
+
+  # Skip kernels whose definition is `throw`.
+  kernelShallowlyEvals = name: kernel: (builtins.tryEval kernel).success;
+
+  kernels = (pkgs.lib.filterAttrs kernelShallowlyEvals pkgs.linuxKernel.vanillaPackages) // {
     inherit (pkgs.linuxKernel.packages)
       linux_5_4_hardened
       linux_5_10_hardened
@@ -48,19 +44,24 @@ let
       linux_rt_6_1
       linux_rt_6_6
       linux_libre
-
       linux_testing
       ;
   };
 
+  maintainers = with pkgs.lib.maintainers; [
+    nequissimus
+    atemu
+    ma27
+  ];
+
 in
-mapAttrs (_: lP: testsForLinuxPackages lP) kernels
+builtins.mapAttrs (_: lP: testsForLinuxPackages lP) kernels
 // {
   passthru = {
     inherit testsForLinuxPackages;
 
     # Useful for development testing of all Kernel configs without building full Kernel
-    configfiles = mapAttrs (_: lP: lP.kernel.configfile) kernels;
+    configfiles = builtins.mapAttrs (_: lP: lP.kernel.configfile) kernels;
 
     testsForKernel = kernel: testsForLinuxPackages (pkgs.linuxPackagesFor kernel);
   };
