From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.suwayomi-server: use runTest
Date: Mon, 21 Apr 2025 18:11:19 +0000
Message-ID: <400589.patch.410aac158bdd@nixpkgs.nixlore.dev>
In-Reply-To: <400589@nixpkgs.nixlore.dev>
References: <400589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400589/commits/410aac158bdddb3af9daa2677a3c9fd49792407f
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix       |  5 ++++-
 nixos/tests/suwayomi-server.nix | 12 ++++--------
 2 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 466fff654e07..79e93ce3b7b3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1388,7 +1388,10 @@ in
   sudo-rs = runTest ./sudo-rs.nix;
   sunshine = runTest ./sunshine.nix;
   suricata = runTest ./suricata.nix;
-  suwayomi-server = handleTest ./suwayomi-server.nix { };
+  suwayomi-server = import ./suwayomi-server.nix {
+    inherit runTest;
+    lib = pkgs.lib;
+  };
   swap-file-btrfs = runTest ./swap-file-btrfs.nix;
   swap-partition = runTest ./swap-partition.nix;
   swap-random-encryption = runTest ./swap-random-encryption.nix;
diff --git a/nixos/tests/suwayomi-server.nix b/nixos/tests/suwayomi-server.nix
index 94f22b7f417b..4be4cf273c38 100644
--- a/nixos/tests/suwayomi-server.nix
+++ b/nixos/tests/suwayomi-server.nix
@@ -1,10 +1,6 @@
-{
-  system ? builtins.currentSystem,
-  pkgs,
-  lib ? pkgs.lib,
-}:
+{ lib, runTest }:
+
 let
-  inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
   inherit (lib) recursiveUpdate;
 
   baseTestConfig = {
@@ -21,7 +17,7 @@ let
 in
 
 {
-  without-auth = makeTest (
+  without-auth = runTest (
     recursiveUpdate baseTestConfig {
       name = "suwayomi-server-without-auth";
 
@@ -33,7 +29,7 @@ in
     }
   );
 
-  with-auth = makeTest (
+  with-auth = runTest (
     recursiveUpdate baseTestConfig {
       name = "suwayomi-server-with-auth";
 
