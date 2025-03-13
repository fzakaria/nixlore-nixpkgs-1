From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/26] nixosTests.armagetronad: migrate to runTest
Date: Thu, 13 Mar 2025 22:59:07 +0000
Message-ID: <389675.patch.dd6cb9fe6702@nixpkgs.nixlore.dev>
In-Reply-To: <389675@nixpkgs.nixlore.dev>
References: <389675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389675/commits/dd6cb9fe67029aa9422464a8c71da6f7f87d275f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/all-tests.nix    |  2 +-
 nixos/tests/armagetronad.nix | 13 +++++--------
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 44287aadb42c..0d0a7a6e8142 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -176,7 +176,7 @@ in {
   apparmor = runTest ./apparmor;
   archi = runTest ./archi.nix;
   aria2 = runTest ./aria2.nix;
-  armagetronad = handleTest ./armagetronad.nix {};
+  armagetronad = runTest ./armagetronad.nix;
   artalk = runTest ./artalk.nix;
   atd = handleTest ./atd.nix {};
   atop = handleTest ./atop.nix {};
diff --git a/nixos/tests/armagetronad.nix b/nixos/tests/armagetronad.nix
index d9c7c5076382..392cdb0437bb 100644
--- a/nixos/tests/armagetronad.nix
+++ b/nixos/tests/armagetronad.nix
@@ -1,11 +1,8 @@
 {
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../.. { inherit system config; },
+  lib,
+  pkgs,
+  ...
 }:
-
-with import ../lib/testing-python.nix { inherit system pkgs; };
-
 let
   user = "alice";
 
@@ -27,9 +24,9 @@ let
     };
 
 in
-makeTest {
+{
   name = "armagetronad";
-  meta = with pkgs.lib.maintainers; {
+  meta = with lib.maintainers; {
     maintainers = [ numinit ];
   };
 
