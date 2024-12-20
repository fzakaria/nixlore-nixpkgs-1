From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: add installer-ng
Date: Fri, 20 Dec 2024 16:14:22 +0000
Message-ID: <366862.patch.a6c3f2147c2d@nixpkgs.nixlore.dev>
In-Reply-To: <366862@nixpkgs.nixlore.dev>
References: <366862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366862/commits/a6c3f2147c2d9829f5e4b263974996babd38e51a
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is similar to the `nixosTests.installer` but with
`system.rebuild.enableNg = true`.
---
 nixos/tests/all-tests.nix                    | 1 +
 nixos/tests/installer.nix                    | 2 ++
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix | 1 +
 3 files changed, 4 insertions(+)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 66c92771771d..d2042f925327 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -480,6 +480,7 @@ in {
   input-remapper = handleTest ./input-remapper.nix {};
   inspircd = handleTest ./inspircd.nix {};
   installer = handleTest ./installer.nix {};
+  installer-ng = handleTest ./installer.nix { rebuildNg = true; };
   installer-systemd-stage-1 = handleTest ./installer-systemd-stage-1.nix {};
   intune = handleTest ./intune.nix {};
   invoiceplane = handleTest ./invoiceplane.nix {};
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 54224302e008..b4e36bcfb0ff 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -3,6 +3,7 @@
   config ? { },
   pkgs ? import ../.. { inherit system config; },
   systemdStage1 ? false,
+  rebuildNg ? false,
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
@@ -702,6 +703,7 @@ let
 
             hardware.enableAllFirmware = mkForce false;
 
+            system.rebuild.enableNg = rebuildNg;
             # The test cannot access the network, so any packages we
             # need must be included in the VM.
             system.extraDependencies =
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index df33313193fe..54bb9e81c308 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -107,6 +107,7 @@ python3Packages.buildPythonApplication rec {
           nixos-rebuild-specialisations-ng
           nixos-rebuild-target-host-ng
           ;
+        inherit (nixosTests.installer-ng) simple;
         repl = callPackage ./tests/repl.nix { };
         # NOTE: this is a passthru test rather than a build-time test because we
         # want to keep the build closures small
