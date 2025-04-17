From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.writefreely: migrate to runTest
Date: Thu, 17 Apr 2025 20:34:27 +0000
Message-ID: <399576.patch.5570aab34033@nixpkgs.nixlore.dev>
In-Reply-To: <399576@nixpkgs.nixlore.dev>
References: <399576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399576/commits/5570aab340330a24de669166ba40e84a4c329bef
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #386873
---
 nixos/tests/all-tests.nix            |  2 +-
 nixos/tests/web-apps/writefreely.nix | 10 +++-------
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9fc6594182b0..2f650f36bb0e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1463,7 +1463,7 @@ in
   wpa_supplicant = import ./wpa_supplicant.nix { inherit pkgs runTest; };
   wordpress = runTest ./wordpress.nix;
   wrappers = handleTest ./wrappers.nix { };
-  writefreely = handleTest ./web-apps/writefreely.nix { };
+  writefreely = import ./web-apps/writefreely.nix { inherit pkgs runTest; };
   wstunnel = runTest ./wstunnel.nix;
   xandikos = runTest ./xandikos.nix;
   xautolock = runTest ./xautolock.nix;
diff --git a/nixos/tests/web-apps/writefreely.nix b/nixos/tests/web-apps/writefreely.nix
index 3f56e1df8ead..fe9889e75332 100644
--- a/nixos/tests/web-apps/writefreely.nix
+++ b/nixos/tests/web-apps/writefreely.nix
@@ -1,16 +1,12 @@
 {
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../../.. { inherit system config; },
+  runTest,
+  ...
 }:
 
-with import ../../lib/testing-python.nix { inherit system pkgs; };
-with pkgs.lib;
-
 let
   writefreelyTest =
     { name, type }:
-    makeTest {
+    runTest {
       name = "writefreely-${name}";
 
       nodes.machine =
