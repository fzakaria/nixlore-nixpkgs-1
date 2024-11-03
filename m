From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/tests/switchTest: Test no boot loader
Date: Sun, 03 Nov 2024 23:53:49 +0000
Message-ID: <353543.patch.40b7674b98ea@nixpkgs.nixlore.dev>
In-Reply-To: <353543@nixpkgs.nixlore.dev>
References: <353543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353543/commits/40b7674b98ea79a540908b36c2d72add66a35218
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/switch-test.nix | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index e00c22b81682..617f4d67d577 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -53,11 +53,8 @@ in {
       environment.systemPackages = [ pkgs.socat ]; # for the socket activation stuff
       users.mutableUsers = false;
 
-      # For boot/switch testing
-      system.build.installBootLoader = lib.mkForce (pkgs.writeShellScript "install-dummy-loader" ''
-        echo "installing dummy bootloader"
-        touch /tmp/bootloader-installed
-      '');
+      # Test that no boot loader still switches, e.g. in the ISO
+      boot.loader.grub.enable = false;
 
       specialisation = rec {
         brokenInitInterface.configuration.config.system.extraSystemBuilderCmds = ''
@@ -672,22 +669,18 @@ in {
         "${stderrRunner} ${otherSystem}/bin/switch-to-configuration test"
     )
 
+    boot_loader_text = "Warning: do not know how to make this configuration bootable; please enable a boot loader."
 
     with subtest("actions"):
         # boot action
-        machine.fail("test -f /tmp/bootloader-installed")
         out = switch_to_specialisation("${machine}", "simpleService", action="boot")
-        assert_contains(out, "installing dummy bootloader")
+        assert_contains(out, boot_loader_text)
         assert_lacks(out, "activating the configuration...")  # good indicator of a system activation
-        machine.succeed("test -f /tmp/bootloader-installed")
-        machine.succeed("rm /tmp/bootloader-installed")
 
         # switch action
-        machine.fail("test -f /tmp/bootloader-installed")
         out = switch_to_specialisation("${machine}", "", action="switch")
-        assert_contains(out, "installing dummy bootloader")
+        assert_contains(out, boot_loader_text)
         assert_contains(out, "activating the configuration...")  # good indicator of a system activation
-        machine.succeed("test -f /tmp/bootloader-installed")
 
         # test and dry-activate actions are tested further down below
 
@@ -795,7 +788,7 @@ in {
 
         # Start a simple service
         out = switch_to_specialisation("${machine}", "simpleService")
-        assert_lacks(out, "installing dummy bootloader")  # test does not install a bootloader
+        assert_lacks(out, boot_loader_text)  # test does not install a bootloader
         assert_lacks(out, "stopping the following units:")
         assert_lacks(out, "NOT restarting the following changed units:")
         assert_contains(out, "reloading the following units: ${dbusService}\n")  # huh
@@ -872,7 +865,7 @@ in {
         # Ensure the service can be started when the activation script isn't in toplevel
         # This is a lot like "Start a simple service", except activation-only deps could be gc-ed
         out = run_switch("${nodes.machine.specialisation.simpleServiceSeparateActivationScript.configuration.system.build.separateActivationScript}/bin/switch-to-configuration");
-        assert_lacks(out, "installing dummy bootloader")  # test does not install a bootloader
+        assert_lacks(out, boot_loader_text)  # test does not install a bootloader
         assert_lacks(out, "stopping the following units:")
         assert_lacks(out, "NOT restarting the following changed units:")
         assert_contains(out, "reloading the following units: ${dbusService}\n")  # huh
