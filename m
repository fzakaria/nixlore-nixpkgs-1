From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.galene: Modernise / simplify test code
Date: Fri, 09 May 2025 12:29:53 +0000
Message-ID: <405556.patch.6bfa191ec321@nixpkgs.nixlore.dev>
In-Reply-To: <405556@nixpkgs.nixlore.dev>
References: <405556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405556/commits/6bfa191ec321e7cc0c87f7f5437e818bd173100a
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- makeTest -> passed-through runTest
- Drop hardcoded sleep & check if galene still runs, it's not really necessary
---
 nixos/tests/all-tests.nix |  2 +-
 nixos/tests/galene.nix    | 24 ++++++++----------------
 2 files changed, 9 insertions(+), 17 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b92e76ed60af..802e2030bc4c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -546,7 +546,7 @@ in
   ft2-clone = runTest ./ft2-clone.nix;
   legit = runTest ./legit.nix;
   mimir = runTest ./mimir.nix;
-  galene = discoverTests (import ./galene.nix);
+  galene = discoverTests (import ./galene.nix { inherit runTest; });
   gancio = runTest ./gancio.nix;
   garage_1 = import ./garage {
     inherit runTest;
diff --git a/nixos/tests/galene.nix b/nixos/tests/galene.nix
index a05dea24eb01..3918e1048147 100644
--- a/nixos/tests/galene.nix
+++ b/nixos/tests/galene.nix
@@ -1,5 +1,6 @@
+{ runTest }:
+
 let
-  makeTest = import ./make-test-python.nix;
   galeneTestGroupsDir = "/var/lib/galene/groups";
   galeneTestGroupFile = "galene-test-config.json";
   galenePort = 8443;
@@ -7,7 +8,7 @@ let
   galeneTestGroupAdminPassword = "1234";
 in
 {
-  basic = makeTest (
+  basic = runTest (
     { pkgs, lib, ... }:
     {
       name = "galene-works";
@@ -56,10 +57,7 @@ in
         with subtest("galene starts"):
             # Starts?
             machine.wait_for_unit("galene")
-
-            # Keeps running after startup?
-            machine.sleep(10)
-            machine.wait_for_unit("galene")
+            machine.wait_for_open_port(${builtins.toString galenePort})
 
             # Reponds fine?
             machine.succeed("curl -s -D - -o /dev/null 'http://localhost:${builtins.toString galenePort}' >&2")
@@ -93,7 +91,7 @@ in
     }
   );
 
-  file-transfer = makeTest (
+  file-transfer = runTest (
     { pkgs, lib, ... }:
     {
       name = "galene-file-transfer-works";
@@ -143,10 +141,7 @@ in
         with subtest("galene starts"):
             # Starts?
             machine.wait_for_unit("galene")
-
-            # Keeps running after startup?
-            machine.sleep(10)
-            machine.wait_for_unit("galene")
+            machine.wait_for_open_port(${builtins.toString galenePort})
 
             # Reponds fine?
             machine.succeed("curl -s -D - -o /dev/null 'http://localhost:${builtins.toString galenePort}' >&2")
@@ -209,7 +204,7 @@ in
     }
   );
 
-  stream = makeTest (
+  stream = runTest (
     { pkgs, lib, ... }:
     let
       galeneTestGroupBotName = "bot";
@@ -281,10 +276,7 @@ in
         with subtest("galene starts"):
             # Starts?
             machine.wait_for_unit("galene")
-
-            # Keeps running after startup?
-            machine.sleep(10)
-            machine.wait_for_unit("galene")
+            machine.wait_for_open_port(${builtins.toString galenePort})
 
             # Reponds fine?
             machine.succeed("curl -s -D - -o /dev/null 'http://localhost:${builtins.toString galenePort}' >&2")
