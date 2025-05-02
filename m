From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networking: Add enable option
Date: Fri, 02 May 2025 17:24:47 +0000
Message-ID: <403687.patch.6a226026c114@nixpkgs.nixlore.dev>
In-Reply-To: <403687@nixpkgs.nixlore.dev>
References: <403687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403687/commits/6a226026c11490ace5b0df5c5093d1e46a2c78be
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option is useful for building minimal embedded NixOS images.
---
 .../modules/services/networking/firewall.nix  |  2 +-
 .../tasks/network-interfaces-scripted.nix     |  4 ++--
 .../tasks/network-interfaces-systemd.nix      |  4 ++--
 nixos/modules/tasks/network-interfaces.nix    |  6 ++++-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/no-networking.nix                 | 24 +++++++++++++++++++
 6 files changed, 35 insertions(+), 6 deletions(-)
 create mode 100644 nixos/tests/no-networking.nix

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index af41f49ac554..18c14a7281d2 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -293,7 +293,7 @@ in
 
   };
 
-  config = lib.mkIf cfg.enable {
+  config = lib.mkIf (config.networking.enable && cfg.enable) {
 
     assertions = [
       {
diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 7bc059d61ea6..f87eeab1f976 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -748,12 +748,12 @@ let
 in
 
 {
-  config = mkMerge [
+  config = lib.mkIf cfg.enable (mkMerge [
     bondWarnings
     (mkIf (!cfg.useNetworkd) normalConfig)
     {
       # Ensure slave interfaces are brought up
       networking.interfaces = genAttrs slaves (i: { });
     }
-  ];
+  ]);
 }
diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index ed903bf9994a..cc9a553e4026 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -210,7 +210,7 @@ let
 in
 
 {
-  config = mkMerge [
+  config = lib.mkIf cfg.enable (mkMerge [
 
     (mkIf config.boot.initrd.network.enable {
       # Note this is if initrd.network.enable, not if
@@ -567,5 +567,5 @@ in
         };
     })
 
-  ];
+  ]);
 }
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index fb8dab1c33ff..05a39293a2be 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -548,6 +548,10 @@ in
   ###### interface
 
   options = {
+    networking.enable = lib.mkEnableOption "networking" // {
+      default = true;
+      example = false;
+    };
 
     networking.hostName = mkOption {
       default = config.system.nixos.distroId;
@@ -1535,7 +1539,7 @@ in
 
   ###### implementation
 
-  config = {
+  config = lib.mkIf cfg.enable {
 
     warnings =
       (concatMap (i: i.warnings) interfaces)
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a00ce39bdf4f..0d502d228a0a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -949,6 +949,7 @@ in
   node-red = runTest ./node-red.nix;
   nomad = runTest ./nomad.nix;
   non-default-filesystems = handleTest ./non-default-filesystems.nix { };
+  no-networking = handleTest ./no-networking.nix { };
   non-switchable-system = runTest ./non-switchable-system.nix;
   noto-fonts = runTest ./noto-fonts.nix;
   noto-fonts-cjk-qt-default-weight = handleTest ./noto-fonts-cjk-qt-default-weight.nix { };
diff --git a/nixos/tests/no-networking.nix b/nixos/tests/no-networking.nix
new file mode 100644
index 000000000000..7263c5e1a654
--- /dev/null
+++ b/nixos/tests/no-networking.nix
@@ -0,0 +1,24 @@
+import ./make-test-python.nix (
+  { pkgs, ... }:
+  {
+    name = "no-networking";
+    meta = {
+      maintainers = [ ];
+    };
+
+    nodes.machine =
+      { ... }:
+      {
+        networking.enable = false;
+      };
+
+    testScript = ''
+      start_all()
+
+      # Assert that the system does not have iproute2
+      machine.fail(
+          'test -e /run/current-system/sw/bin/ip'
+      )
+    '';
+  }
+)
