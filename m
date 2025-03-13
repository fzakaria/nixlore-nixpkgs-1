From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/26] nixosTests.alice-lg: migrate to runTest
Date: Thu, 13 Mar 2025 22:58:53 +0000
Message-ID: <389675.patch.1f264807a9e3@nixpkgs.nixlore.dev>
In-Reply-To: <389675@nixpkgs.nixlore.dev>
References: <389675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389675/commits/1f264807a9e36b2fab92d86186bcfa771e02616e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/alice-lg.nix  | 14 +++-----------
 nixos/tests/all-tests.nix |  2 +-
 2 files changed, 4 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/alice-lg.nix b/nixos/tests/alice-lg.nix
index 7397ed3779dc..f2f21e3e61a2 100644
--- a/nixos/tests/alice-lg.nix
+++ b/nixos/tests/alice-lg.nix
@@ -1,18 +1,10 @@
 # This test does a basic functionality check for alice-lg
-
 {
-  system ? builtins.currentSystem,
-  pkgs ? import ../.. {
-    inherit system;
-    config = { };
-  },
+  pkgs,
+  ...
 }:
 
-let
-  inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
-  inherit (pkgs.lib) optionalString;
-in
-makeTest {
+{
   name = "alice-lg";
   nodes = {
     host1 = {
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 97feba7470a8..1443836e36f1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -158,7 +158,7 @@ in {
   airsonic = runTest ./airsonic.nix;
   akkoma = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./akkoma.nix {};
   akkoma-confined = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./akkoma.nix { confined = true; };
-  alice-lg = handleTest ./alice-lg.nix {};
+  alice-lg = runTest ./alice-lg.nix;
   alloy = handleTest ./alloy.nix {};
   allTerminfo = handleTest ./all-terminfo.nix {};
   alps = handleTest ./alps.nix {};
