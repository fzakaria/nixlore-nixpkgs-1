From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/35] nixosTests.birdwatcher: handleTest -> runTest
Date: Sat, 07 Jun 2025 10:24:50 +0000
Message-ID: <414711.patch.404d25243c46@nixpkgs.nixlore.dev>
In-Reply-To: <414711@nixpkgs.nixlore.dev>
References: <414711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414711/commits/404d25243c469c716634b3fa6e8d05a2524f2557
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix   |  2 +-
 nixos/tests/birdwatcher.nix | 18 +++---------------
 2 files changed, 4 insertions(+), 16 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 48e763ef90ef..3a0ce587a510 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -255,7 +255,7 @@ in
     inherit runTest;
     package = pkgs.bird3;
   };
-  birdwatcher = handleTest ./birdwatcher.nix { };
+  birdwatcher = runTest ./birdwatcher.nix;
   bitbox-bridge = runTest ./bitbox-bridge.nix;
   bitcoind = runTest ./bitcoind.nix;
   bittorrent = runTest ./bittorrent.nix;
diff --git a/nixos/tests/birdwatcher.nix b/nixos/tests/birdwatcher.nix
index f82d0823b9df..69bb15eadcf7 100644
--- a/nixos/tests/birdwatcher.nix
+++ b/nixos/tests/birdwatcher.nix
@@ -1,21 +1,10 @@
 # This test does a basic functionality check for birdwatcher
 
 {
-  system ? builtins.currentSystem,
-  pkgs ? import ../.. {
-    inherit system;
-    config = { };
-  },
-}:
-
-let
-  inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
-  inherit (pkgs.lib) optionalString;
-in
-makeTest {
   name = "birdwatcher";
-  nodes = {
-    host1 = {
+  nodes.host1 =
+    { pkgs, ... }:
+    {
       environment.systemPackages = with pkgs; [ jq ];
       services.bird = {
         enable = true;
@@ -84,7 +73,6 @@ makeTest {
         '';
       };
     };
-  };
 
   testScript = ''
     start_all()
