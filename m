From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/35] nixosTests.cloud-init-hostname: handleTest -> runTest
Date: Sat, 07 Jun 2025 10:25:04 +0000
Message-ID: <414711.patch.501fabc856d5@nixpkgs.nixlore.dev>
In-Reply-To: <414711@nixpkgs.nixlore.dev>
References: <414711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414711/commits/501fabc856d502cddf7da90e5f8c5b0d8d956803
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  2 +-
 nixos/tests/cloud-init-hostname.nix | 23 ++++++-----------------
 2 files changed, 7 insertions(+), 18 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 838a04b0577b..8535c8d10062 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -319,7 +319,7 @@ in
   clatd = runTest ./clatd.nix;
   clickhouse = import ./clickhouse { inherit runTest; };
   cloud-init = runTest ./cloud-init.nix;
-  cloud-init-hostname = handleTest ./cloud-init-hostname.nix { };
+  cloud-init-hostname = runTest ./cloud-init-hostname.nix;
   cloudlog = runTest ./cloudlog.nix;
   cntr = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./cntr.nix { };
   cockpit = runTest ./cockpit.nix;
diff --git a/nixos/tests/cloud-init-hostname.nix b/nixos/tests/cloud-init-hostname.nix
index c3d71e8ef0d5..0f0c0b20d426 100644
--- a/nixos/tests/cloud-init-hostname.nix
+++ b/nixos/tests/cloud-init-hostname.nix
@@ -1,12 +1,4 @@
-{
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../.. { inherit system config; },
-}:
-
-with import ../lib/testing-python.nix { inherit system pkgs; };
-with pkgs.lib;
-
+{ lib, pkgs, ... }:
 let
   # Hostname can also be set through "hostname" in user-data.
   # This is how proxmox configures hostname through cloud-init.
@@ -27,16 +19,13 @@ let
       ${pkgs.cdrkit}/bin/genisoimage -volid cidata -joliet -rock -o $out/metadata.iso $out/iso
     '';
   };
-
 in
-makeTest {
+{
   name = "cloud-init-hostname";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [
-      lewo
-      illustris
-    ];
-  };
+  meta.maintainers = with lib.maintainers; [
+    lewo
+    illustris
+  ];
 
   nodes.machine2 =
     { ... }:
