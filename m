From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.nix-upgrade: fix failing test
Date: Sat, 05 Oct 2024 16:54:48 +0000
Message-ID: <346702.patch.c2621cb78a2c@nixpkgs.nixlore.dev>
In-Reply-To: <346702@nixpkgs.nixlore.dev>
References: <346702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346702/commits/c2621cb78a2cb347961bba8a7a4be8872138797b
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test currently fails because we attempt to switch to a NixOS
configuration that is _very_ different from the one we are switching
from (e.g. the new configuration has an entirely empty /etc/fstab,
causing switch-to-configuration to want to start unmounting all
filesystems defined in the old configuration).
---
 nixos/tests/nix/upgrade.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/nixos/tests/nix/upgrade.nix b/nixos/tests/nix/upgrade.nix
index c55441586b32..e4cd0cb09b8f 100644
--- a/nixos/tests/nix/upgrade.nix
+++ b/nixos/tests/nix/upgrade.nix
@@ -7,17 +7,6 @@ let
       ${pkgs.system} = "${nixVersions.latest}";
     }'';
 
-  inputDrv = import ../.. {
-    configuration = {
-      imports = [ nixos-module ];
-      nix.package = nixVersions.latest;
-      boot.isContainer = true;
-
-      users.users.alice.isNormalUser = true;
-    };
-    system = pkgs.system;
-  };
-
   nixos-module = builtins.toFile "nixos-module.nix" ''
     { lib, pkgs, modulesPath, ... }:
     {
@@ -53,8 +42,13 @@ pkgs.testers.nixosTest {
     nix.package = nixVersions.stable;
     system.extraDependencies = [
       fallback-paths-external
-      inputDrv.system
     ];
+
+    specialisation.newer-nix.configuration = {
+      nix.package = lib.mkForce nixVersions.latest;
+
+      users.users.alice.isNormalUser = true;
+    };
   };
 
   testScript = ''
@@ -91,7 +85,7 @@ pkgs.testers.nixosTest {
 
     with subtest("upgrade-via-switch-to-configuration"):
         # not using nixos-rebuild due to nix-instantiate being called and forcing all drv's to be rebuilt
-        print(machine.succeed("${inputDrv.system.outPath}/bin/switch-to-configuration switch"))
+        print(machine.succeed("/run/current-system/specialisation/newer-nix/bin/switch-to-configuration switch"))
         result = machine.succeed("nix --version")
         print(result)
 
