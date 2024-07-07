From: "Joshua Trees" <me@jtrees.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add failing test for nixos-rebuild with specialisation
Date: Sun, 07 Jul 2024 11:34:50 +0000
Message-ID: <325238.patch.3327b025bf06@nixpkgs.nixlore.dev>
In-Reply-To: <325238@nixpkgs.nixlore.dev>
References: <325238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325238/commits/3327b025bf060cafb02171216e83a0fc8d3ff607
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |   1 +
 ...s-rebuild-specialisations-systemd-boot.nix | 105 ++++++++++++++++++
 2 files changed, 106 insertions(+)
 create mode 100644 nixos/tests/nixos-rebuild-specialisations-systemd-boot.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1f6826e13b5c..41584907786b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -660,6 +660,7 @@ in {
   nixos-generate-config = handleTest ./nixos-generate-config.nix {};
   nixos-rebuild-install-bootloader = handleTestOn ["x86_64-linux"] ./nixos-rebuild-install-bootloader.nix {};
   nixos-rebuild-specialisations = handleTestOn ["x86_64-linux"] ./nixos-rebuild-specialisations.nix {};
+  nixos-rebuild-specialisations-systemd-boot = handleTestOn ["x86_64-linux"] ./nixos-rebuild-specialisations-systemd-boot.nix {};
   nixos-rebuild-target-host = handleTest ./nixos-rebuild-target-host.nix {};
   nixpkgs = pkgs.callPackage ../modules/misc/nixpkgs/test.nix { inherit evalMinimalConfig; };
   nixseparatedebuginfod = handleTest ./nixseparatedebuginfod.nix {};
diff --git a/nixos/tests/nixos-rebuild-specialisations-systemd-boot.nix b/nixos/tests/nixos-rebuild-specialisations-systemd-boot.nix
new file mode 100644
index 000000000000..73ba89a14f0c
--- /dev/null
+++ b/nixos/tests/nixos-rebuild-specialisations-systemd-boot.nix
@@ -0,0 +1,105 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "nixos-rebuild-specialisations-systemd-boot";
+
+  nodes = {
+    machine = { lib, pkgs, ... }: {
+      imports = [
+        ../modules/profiles/installation-device.nix
+        ../modules/profiles/base.nix
+      ];
+
+      nix.settings = {
+        substituters = lib.mkForce [ ];
+        hashed-mirrors = null;
+        connect-timeout = 1;
+      };
+
+      system.includeBuildDependencies = true;
+
+      boot.loader.systemd-boot.enable = true;
+      boot.loader.efi.canTouchEfiVariables = true;
+      environment.systemPackages = [ pkgs.efibootmgr ];
+
+      # TODO: Lower these values.
+      virtualisation = {
+        cores = 16;
+        memorySize = 8192;
+        useBootLoader = true;
+        useEFIBoot = true;
+      };
+    };
+  };
+
+  testScript =
+    let
+      configFile = pkgs.writeText "configuration.nix" ''
+        { lib, pkgs, ... }: {
+          imports = [
+            ./hardware-configuration.nix
+            <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
+          ];
+
+          documentation.enable = false;
+
+          boot.loader.systemd-boot.enable = true;
+          boot.loader.efi.canTouchEfiVariables = true;
+
+          environment.systemPackages = with pkgs; [
+            efibootmgr
+            jq
+            (writeShellScriptBin "parent" "")
+          ];
+
+          specialisation.foo = {
+            inheritParentConfig = true;
+
+            configuration = { ... }: {
+              environment.systemPackages = [
+                (pkgs.writeShellScriptBin "foo" "")
+              ];
+            };
+          };
+
+          specialisation.bar = {
+            inheritParentConfig = true;
+
+            configuration = { ... }: {
+              environment.systemPackages = [
+                (pkgs.writeShellScriptBin "bar" "")
+              ];
+            };
+          };
+        }
+      '';
+
+    in
+    ''
+      ## Arrange ##
+
+      machine.start()
+      machine.succeed("udevadm settle")
+      machine.wait_for_unit("multi-user.target")
+
+      machine.succeed("nixos-generate-config")
+      machine.copy_from_host(
+          "${configFile}",
+          "/etc/nixos/configuration.nix",
+      )
+
+      ## Act ##
+
+      machine.succeed("nixos-rebuild switch --specialisation foo")
+
+      ## Assert ##
+
+      # Assertion: foo specialisation was activated
+      machine.succeed("parent")
+      machine.succeed("foo")
+      machine.fail("bar")
+
+      # Assertion: foo specialisation is the default boot option
+      expected_default_boot_path = "/boot/loader/entries/nixos-generation-2-specialisation-foo.conf";
+      actual_default_boot_path = machine.succeed("bootctl list --json=short | jq --raw-output '.[] | select(.isDefault==true) | .path'").strip();
+      assert actual_default_boot_path == expected_default_boot_path, f'Wrong default boot path.\nExpected: {expected_default_boot_path}\nGot:      {actual_default_boot_path}';
+    '';
+})
