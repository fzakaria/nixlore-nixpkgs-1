From: =?utf-8?q?Jo=C3=A3o_Nogueira?= <22820003+c4f3z1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixosTests.nix-ld: migrate to `runTest`
Date: Wed, 16 Apr 2025 23:25:14 +0000
Message-ID: <399334.patch.84137f5adbda@nixpkgs.nixlore.dev>
In-Reply-To: <399334@nixpkgs.nixlore.dev>
References: <399334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399334/commits/84137f5adbdab2f44869e95910fd05f36da6d16c
X-GitHub-Login: c4f3z1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/386873
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/nix-ld.nix    | 27 ++++++++++-----------------
 2 files changed, 11 insertions(+), 18 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 78bc07a59a37..cd61eae0c862 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -914,7 +914,7 @@ in
   nifi = runTestOn [ "x86_64-linux" ] ./web-apps/nifi.nix;
   nitter = handleTest ./nitter.nix { };
   nix-config = handleTest ./nix-config.nix { };
-  nix-ld = handleTest ./nix-ld.nix { };
+  nix-ld = runTest ./nix-ld.nix;
   nix-misc = handleTest ./nix/misc.nix { };
   nix-upgrade = handleTest ./nix/upgrade.nix { inherit (pkgs) nixVersions; };
   nix-required-mounts = runTest ./nix-required-mounts;
diff --git a/nixos/tests/nix-ld.nix b/nixos/tests/nix-ld.nix
index 9a1f7110eeea..0b89b99a33b5 100644
--- a/nixos/tests/nix-ld.nix
+++ b/nixos/tests/nix-ld.nix
@@ -1,14 +1,12 @@
+{ ... }:
 {
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../.. { inherit system config; },
-}:
-let
-  inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
-  shared =
+  name = "nix-ld";
+
+  nodes.machine =
     { config, pkgs, ... }:
     {
       programs.nix-ld.enable = true;
+
       environment.systemPackages = [
         (pkgs.runCommand "patched-hello" { } ''
           install -D -m755 ${pkgs.hello}/bin/hello $out/bin/hello
@@ -16,14 +14,9 @@ let
         '')
       ];
     };
-in
-{
-  nix-ld = makeTest {
-    name = "nix-ld";
-    nodes.machine = shared;
-    testScript = ''
-      start_all()
-      machine.succeed("hello")
-    '';
-  };
+
+  testScript = ''
+    start_all()
+    machine.succeed("hello")
+  '';
 }
