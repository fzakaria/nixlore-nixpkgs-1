From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networking: add `networking.machineId`
Date: Sat, 03 Feb 2024 20:05:23 +0000
Message-ID: <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
In-Reply-To: <286140@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140/commits/be909cf5e82ac90d5a477f77173bbea5ad67ee16
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-2-init.sh  |  4 +-
 nixos/modules/tasks/network-interfaces.nix | 65 ++++++++++++++++++----
 nixos/tests/all-tests.nix                  |  1 +
 nixos/tests/networking-machineid.nix       | 15 +++++
 4 files changed, 73 insertions(+), 12 deletions(-)
 create mode 100644 nixos/tests/networking-machineid.nix

diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index a89e3d817637..3bc9504b2c88 100755
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -130,7 +130,9 @@ ln -sfn "$systemConfig" /run/booted-system
 # and systemd will immediately fill in the file when it starts, so just
 # creating it is enough. This `: >>` pattern avoids forking and avoids changing
 # the mtime if the file already exists.
-: >> /etc/machine-id
+if ! [ -e "/etc/machine-id" ]; then
+    : >> /etc/machine-id
+fi
 
 
 # No need to restore the stdout/stderr streams we never redirected and
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 7e3e24c727b2..a80b0d0adc3a 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -54,6 +54,25 @@ let
   subsystemDevice = interface:
     "sys-subsystem-net-devices-${escapeSystemdPath interface}.device";
 
+  # From https://www.freedesktop.org/software/systemd/man/machine-id.html:
+  # "[The machine] ID uniquely identifies the host.
+  # It should be considered "confidential", and must not be exposed
+  # in untrusted environments, in particular on the network.
+  # If a stable unique identifier that is tied to the machine
+  # is needed for some application, the machine ID
+  # or any part of it must not be used directly.
+  # Instead the machine ID should be hashed with
+  # a cryptographic, keyed hash function, using a fixed,
+  # application-specific key. That way the ID will be properly unique,
+  # and derived in a constant way from the machine ID but there will
+  # be no way to retrieve the original machine ID
+  # from the application-specific one."
+  hashMachineIdToHostId = machineId: let
+    # Application ID generated with systemd-id128 -p new
+    ourApplicationId = "74cc6efc7e6e4745afece542492fd4e6";
+    hash = builtins.hashString "sha256" "${machineId}${ourApplicationId}";
+  in lib.substring 0 8 hash;
+
   addrOpts = v:
     assert v == 4 || v == 6;
     { options = {
@@ -521,18 +540,17 @@ in
     };
 
     networking.hostId = mkOption {
-      default = null;
+      default = if config.networking.machineId != null then hashMachineIdToHostId config.networking.machineId else null;
+      defaultText = literalExpression ''
+        if config.networking.machineId != null then hashMachineIdToHostId config.networking.machineId else null
+      '';
       example = "4e98920d";
-      type = types.nullOr types.str;
+      type = types.nullOr (types.strMatching "[0-9a-f]{8}");
       description = ''
-        The 32-bit host ID of the machine, formatted as 8 hexadecimal characters.
+        The 32-bit host ID of the machine, formatted as 8 hexadecimal lowercase characters.
 
-        You should try to make this ID unique among your machines. You can
-        generate a random 32-bit ID using the following commands:
-
-        `head -c 8 /etc/machine-id`
-
-        (this derives it from the machine-id that systemd generates) or
+        You must make this ID unique among your machines. You can
+        generate a random 32-bit ID using the following command:
 
         `head -c4 /dev/urandom | od -A none -t x4`
 
@@ -541,6 +559,28 @@ in
       '';
     };
 
+    networking.machineId = mkOption {
+      default = null;
+      example = "b23d9f80c4494c00b632f2f6448aaa72";
+      type = types.nullOr (types.strMatching "[0-9a-f]{32}");
+      description = ''
+        The [128-bit machine ID](https://www.freedesktop.org/software/systemd/man/latest/machine-id.html)
+        of the machine, formatted as 32 hexadecimal lowercase characters.
+
+        You must make this ID unique among your machines.
+        The ID is generated randomly on boot, if it does not already exists.
+
+        The current machine ID can be found in `/etc/machine-id`.
+
+        The primary use case is to ensure a unique identifier for the computer, used
+        by e.g. systemd journal.
+        If `networking.machineId` is set, but `networking.hostId` is not set, the
+        hostId will be derived from the machineId.
+
+        You can generate a random id with `openssl rand -hex 16`.
+      '';
+    };
+
     networking.enableIPv6 = mkOption {
       default = true;
       type = types.bool;
@@ -1370,9 +1410,10 @@ in
         '';
       })) ++ [
         {
-          assertion = cfg.hostId == null || (stringLength cfg.hostId == 8 && isHexString cfg.hostId);
-          message = "Invalid value given to the networking.hostId option.";
+          assertion = cfg.machineId == null || (cfg.machineId != "b23d9f80c4494c00b632f2f6448aaa72");
+          message = "The networking.machineId option must not be the same as the example. Instead generate a new random ID using `openssl rand -hex 16`.";
         }
+
       ];
 
     boot.kernelModules = [ ]
@@ -1414,6 +1455,8 @@ in
 
     environment.etc.hostid = mkIf (cfg.hostId != null) { source = hostidFile; };
     boot.initrd.systemd.contents."/etc/hostid" = mkIf (cfg.hostId != null) { source = hostidFile; };
+    environment.etc.machine-id = mkIf (cfg.machineId != null) { text = cfg.machineId + "\n"; };
+    boot.initrd.systemd.contents."/etc/machine-id" = mkIf (cfg.machineId != null) { text = cfg.machineId + "\n"; };
 
     # static hostname configuration needed for hostnamectl and the
     # org.freedesktop.hostname1 dbus service (both provided by systemd)
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d4da32c44990..334e14580451 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -609,6 +609,7 @@ in {
   netbox-upgrade = handleTest ./web-apps/netbox-upgrade.nix {};
   # TODO: put in networking.nix after the test becomes more complete
   networkingProxy = handleTest ./networking-proxy.nix {};
+  networkingMachineid = handleTest ./networking-machineid.nix {};
   nextcloud = handleTest ./nextcloud {};
   nexus = handleTest ./nexus.nix {};
   # TODO: Test nfsv3 + Kerberos
diff --git a/nixos/tests/networking-machineid.nix b/nixos/tests/networking-machineid.nix
new file mode 100644
index 000000000000..2d984d199559
--- /dev/null
+++ b/nixos/tests/networking-machineid.nix
@@ -0,0 +1,15 @@
+import ./make-test-python.nix ({ pkgs, lib, ...} : {
+  name = "networking-machineid";
+
+  meta.maintainers = [ pkgs.lib.maintainers.eyjhb ];
+
+  nodes.machine.networking.machineId = "7d3a942d3709b36857a06affc5019ba2";
+
+  testScript = { nodes, ... }:
+    ''
+      start_all()
+      machine.wait_for_unit("multi-user.target")
+      assert "${nodes.machine.networking.machineId}\n" == machine.succeed("cat /etc/machine-id")
+      assert "d086d05f\n" == machine.succeed("cat /etc/hostid | ${pkgs.xxd}/bin/xxd -p")
+    '';
+})
