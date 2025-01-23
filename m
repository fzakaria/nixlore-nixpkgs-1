From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/grist-core: init
Date: Thu, 23 Jan 2025 17:07:34 +0000
Message-ID: <376176.patch.6f1cd5908696@nixpkgs.nixlore.dev>
In-Reply-To: <376176@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176/commits/6f1cd59086962ca096d0ac26d24771aec32471d0
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basic smoketest for the gVisor sandboxing.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/tests/all-tests.nix              |  9 ++-------
 nixos/tests/grist-core.nix             | 20 ++++++++++++++++++++
 pkgs/by-name/gr/grist-core/package.nix |  2 ++
 3 files changed, 24 insertions(+), 7 deletions(-)
 create mode 100644 nixos/tests/grist-core.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e3e2f5763d17..53bb51006e3e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1,11 +1,9 @@
 {
   system,
   pkgs,
-
   # Projects the test configuration into a the desired value; usually
   # the test runner: `config: config.test`.
   callTest,
-
 }:
 # The return value of this function will be an attrset with arbitrary depth and
 # the `anything` returned by callTest at its test leaves.
@@ -14,9 +12,7 @@
 # where said tests are unsupported.
 # Example callTest that just extracts the derivation from the test:
 #   callTest = t: t.test;
-
 with pkgs.lib;
-
 let
   discoverTests =
     val:
@@ -140,10 +136,8 @@ let
       _class = "nixosTest";
       node.pkgs = pkgs.pkgsLinux;
     };
-
 in
 {
-
   # Testing the test driver
   nixos-test-driver = {
     extra-python-packages = handleTest ./nixos-test-driver/extra-python-packages.nix { };
@@ -554,9 +548,9 @@ in
   gnome-xorg = handleTest ./gnome-xorg.nix { };
   gns3-server = handleTest ./gns3-server.nix { };
   gnupg = handleTest ./gnupg.nix { };
-  goatcounter = handleTest ./goatcounter.nix { };
   go-camo = handleTest ./go-camo.nix { };
   go-neb = runTest ./go-neb.nix;
+  goatcounter = handleTest ./goatcounter.nix { };
   gobgpd = handleTest ./gobgpd.nix { };
   gocd-agent = handleTest ./gocd-agent.nix { };
   gocd-server = handleTest ./gocd-server.nix { };
@@ -574,6 +568,7 @@ in
   grav = runTest ./web-apps/grav.nix;
   graylog = handleTest ./graylog.nix { };
   greetd-no-shadow = handleTest ./greetd-no-shadow.nix { };
+  grist-core = runTest ./grist-core.nix;
   grocy = runTest ./grocy.nix;
   grow-partition = runTest ./grow-partition.nix;
   grub = handleTest ./grub.nix { };
diff --git a/nixos/tests/grist-core.nix b/nixos/tests/grist-core.nix
new file mode 100644
index 000000000000..521c838f2e7a
--- /dev/null
+++ b/nixos/tests/grist-core.nix
@@ -0,0 +1,20 @@
+{ lib, ... }:
+{
+  name = "grist";
+  meta.maintainers = with lib.maintainers; [ scandiravian ];
+
+  nodes.machine = {
+    services.grist-core = {
+      enable = true;
+
+      settings = {
+        DEBUG = "1";
+      };
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("grist-core.service")
+    machine.wait_until_succeeds("curl --fail http://[::1]:8484", 15)
+  '';
+}
diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
index 6d79d597f918..2d1666690c72 100644
--- a/pkgs/by-name/gr/grist-core/package.nix
+++ b/pkgs/by-name/gr/grist-core/package.nix
@@ -12,6 +12,7 @@
   node-pre-gyp,
   makeWrapper,
   gitUpdater,
+  nixosTests,
 }:
 stdenv.mkDerivation rec {
   pname = "grist-core";
@@ -64,6 +65,7 @@ stdenv.mkDerivation rec {
   passthru = {
     pythonEnv = python3.withPackages (_: propagatedBuildInputs);
     updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = { inherit (nixosTests) grist-core; };
   };
 
   configurePhase = ''
