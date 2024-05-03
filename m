From: "Martin Schwaighofer" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: add configuration revision tests
Date: Fri, 03 May 2024 15:49:18 +0000
Message-ID: <308837.patch.0887fd8696e0@nixpkgs.nixlore.dev>
In-Reply-To: <308837@nixpkgs.nixlore.dev>
References: <308837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308837/commits/0887fd8696e0d3a8d7f676e04b9ca1d638219042
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The added tests ensure that nixos-version --json and --configuration-revision
return the git revision set via system.configurationRevision.
I erroneously opened https://github.com/NixOS/nixpkgs/issues/303945, because
I thought this functionality was broken, but I had just removed configurationRevision
from my config by mistake.
The test ensures this is working as intended.
---
 nixos/tests/misc.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/misc.nix b/nixos/tests/misc.nix
index e7842debba7a..232cdaa5bdd6 100644
--- a/nixos/tests/misc.nix
+++ b/nixos/tests/misc.nix
@@ -2,6 +2,7 @@
 
 import ./make-test-python.nix ({ lib, pkgs, ...} : let
   foo = pkgs.writeText "foo" "Hello World";
+  fakeSelfDotRev = "a5c58fc8bea401cea8db100cfa41431679716d81";
 in {
   name = "misc";
   meta.maintainers = with lib.maintainers; [ eelco ];
@@ -40,6 +41,7 @@ in {
       boot.kernel.sysctl."vm.swappiness" = 1;
       boot.kernelParams = [ "vsyscall=emulate" ];
       system.extraDependencies = [ foo ];
+      system.configurationRevision = fakeSelfDotRev;
     };
 
   testScript =
@@ -68,6 +70,8 @@ in {
 
       with subtest("nixos-version"):
           machine.succeed("[ `nixos-version | wc -w` = 2 ]")
+          machine.succeed("nixos-version --configuration-revision | grep ${fakeSelfDotRev}")
+          machine.succeed("nixos-version --json | grep ${fakeSelfDotRev}")
 
       with subtest("nixos-rebuild"):
           assert "NixOS module" in machine.succeed("nixos-rebuild --help")
