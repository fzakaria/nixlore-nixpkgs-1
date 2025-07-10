From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.suwayomi-server: handleTest -> runTest
Date: Thu, 10 Jul 2025 15:04:38 +0000
Message-ID: <424074.patch.dda9d6e8d10e@nixpkgs.nixlore.dev>
In-Reply-To: <424074@nixpkgs.nixlore.dev>
References: <424074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424074/commits/dda9d6e8d10e700ea2a522e192e504ff33627098
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix       |  5 ++++-
 nixos/tests/suwayomi-server.nix | 36 +++++++++++++++------------------
 2 files changed, 20 insertions(+), 21 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5beb6b265e4d..998544f3189e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1324,7 +1324,10 @@ in
   sudo-rs = runTest ./sudo-rs.nix;
   sunshine = runTest ./sunshine.nix;
   suricata = runTest ./suricata.nix;
-  suwayomi-server = handleTest ./suwayomi-server.nix { };
+  suwayomi-server = import ./suwayomi-server.nix {
+    inherit (pkgs) lib;
+    inherit runTest;
+  };
   swap-file-btrfs = runTest ./swap-file-btrfs.nix;
   swap-partition = runTest ./swap-partition.nix;
   swap-random-encryption = runTest ./swap-random-encryption.nix;
diff --git a/nixos/tests/suwayomi-server.nix b/nixos/tests/suwayomi-server.nix
index 7f7da9c3d831..b1392b6aafd8 100644
--- a/nixos/tests/suwayomi-server.nix
+++ b/nixos/tests/suwayomi-server.nix
@@ -1,22 +1,9 @@
-{
-  system ? builtins.currentSystem,
-  pkgs,
-  lib ? pkgs.lib,
-}:
-let
-  inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
-  inherit (lib) recursiveUpdate;
+{ lib, runTest }:
 
+let
   baseTestConfig = {
     meta.maintainers = with lib.maintainers; [ ratcornu ];
-    nodes.machine =
-      { pkgs, ... }:
-      {
-        services.suwayomi-server = {
-          enable = true;
-          settings.server.port = 1234;
-        };
-      };
+
     testScript = ''
       machine.wait_for_unit("suwayomi-server.service")
       machine.wait_for_open_port(1234)
@@ -26,14 +13,23 @@ let
 in
 
 {
-  without-auth = makeTest (
-    recursiveUpdate baseTestConfig {
+  without-auth = runTest (
+    baseTestConfig
+    // {
       name = "suwayomi-server-without-auth";
+
+      nodes.machine = {
+        services.suwayomi-server = {
+          enable = true;
+          settings.server.port = 1234;
+        };
+      };
     }
   );
 
-  with-auth = makeTest (
-    recursiveUpdate baseTestConfig {
+  with-auth = runTest (
+    baseTestConfig
+    // {
       name = "suwayomi-server-with-auth";
 
       nodes.machine =
