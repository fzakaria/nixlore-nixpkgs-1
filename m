From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/ethercat: add test
Date: Tue, 09 Apr 2024 22:49:09 +0000
Message-ID: <302959.patch.7e95ba9df377@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959/commits/7e95ba9df377bfe5f5463a325e201c53af067609
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/ethercat.nix            | 68 +++++++++++++++++++++++++++++
 pkgs/by-name/et/ethercat/common.nix | 16 +++++--
 3 files changed, 81 insertions(+), 4 deletions(-)
 create mode 100644 nixos/tests/ethercat.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index db89304691f8..f534ec637922 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -323,6 +323,7 @@ in {
   etcd-cluster = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./etcd/etcd-cluster.nix {};
   etebase-server = handleTest ./etebase-server.nix {};
   etesync-dav = handleTest ./etesync-dav.nix {};
+  ethercat = handleTest ./ethercat.nix {};
   evcc = handleTest ./evcc.nix {};
   fail2ban = handleTest ./fail2ban.nix { };
   fakeroute = handleTest ./fakeroute.nix {};
diff --git a/nixos/tests/ethercat.nix b/nixos/tests/ethercat.nix
new file mode 100644
index 000000000000..f9ee71d00aca
--- /dev/null
+++ b/nixos/tests/ethercat.nix
@@ -0,0 +1,68 @@
+import ./make-test-python.nix (
+  {
+    pkgs,
+    lib,
+    ...
+  }:
+  let
+    macAddress = "00:11:22:33:44:55";
+
+    # ec_e1000 module is not supported on more recent kernels
+    kernelPackages = pkgs.linuxPackages_5_15;
+  in
+  {
+    name = "ethercat";
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [ stv0g ];
+    };
+
+    nodes.machine =
+      { pkgs, config, ... }:
+      {
+        boot.kernelPackages = kernelPackages;
+
+        virtualisation.qemu.networkingOptions = [
+          "-net"
+          "nic,model=e1000,macaddr=${macAddress}"
+        ];
+
+        hardware.ethercat = {
+          enable = true;
+
+          masters = [
+            {
+              primary = macAddress;
+            }
+          ];
+
+          deviceModules = [
+            "e1000"
+          ];
+        };
+      };
+
+    testScript = ''
+      machine.wait_for_unit("multi-user.target")
+
+      with subtest("EtherCAT kernel modules are loaded"):
+        out = machine.succeed("lsmod")
+        modules = [line.split()[0] for line in out.splitlines()]
+
+        assert "ec_master" in modules, "ec_master not loaded"
+        assert "ec_e1000" in modules, "ec_e1000 not loaded"
+
+      with subtest("EtherCAT master is configured"):
+        out = machine.succeed("dmesg")
+        assert "EtherCAT: Master driver ${kernelPackages.ethercat.version}" in out
+        assert "EtherCAT: Accepting ${macAddress} as main device for master 0." in out
+        assert "EtherCAT: 1 master waiting for devices." in out
+        assert "EtherCAT 0: Link state of ecm0 changed to UP" in out
+
+      with subtest("Command line tool works"):
+        out = machine.succeed("ethercat master --master 0")
+        assert "Phase: Idle" in out
+        assert "Link: UP" in out
+        assert "Main: ${macAddress} (attached)" in out
+    '';
+  }
+)
diff --git a/pkgs/by-name/et/ethercat/common.nix b/pkgs/by-name/et/ethercat/common.nix
index 41d22d3b36c6..ea5a14b1e596 100644
--- a/pkgs/by-name/et/ethercat/common.nix
+++ b/pkgs/by-name/et/ethercat/common.nix
@@ -1,10 +1,13 @@
 {
-  lib,
+  autoreconfHook,
   fetchFromGitLab,
-  stdenv,
   gitUpdater,
-  autoreconfHook,
+  lib,
+  nixosTests,
   pkg-config,
+  stdenv,
+
+  # Options
   withDocs ? false,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -60,7 +63,12 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
   separateDebugInfo = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru = {
+    updateScript = gitUpdater { };
+    tests = {
+      inherit (nixosTests) ethercat;
+    };
+  };
 
   meta = {
     description = "IgH EtherCAT Master for Linux";
