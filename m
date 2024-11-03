From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/switchTest: Add test for dbus reloading
Date: Sun, 03 Nov 2024 23:53:51 +0000
Message-ID: <353543.patch.f92ec1bc9399@nixpkgs.nixlore.dev>
In-Reply-To: <353543@nixpkgs.nixlore.dev>
References: <353543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353543/commits/f92ec1bc93990197895f4ce4bcf29354a738f830
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/switch-test.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index 98b145c58e81..a55155579b4b 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -593,6 +593,19 @@ in {
           imports = [ slice.configuration ];
           systemd.slices.testslice.sliceConfig.MemoryMax = lib.mkForce null;
         };
+
+        dbusReload.configuration = { config, ... }: let
+          dbusService = {
+            "dbus" = "dbus";
+            "broker" = "dbus-broker";
+          }.${config.services.dbus.implementation};
+        in {
+          # We want to make sure that stc catches this as a reload,
+          # not a restart.
+          systemd.services.${dbusService}.restartTriggers = [
+            (pkgs.writeText "dbus-reload-dummy" "dbus reload dummy")
+          ];
+        };
       };
     };
 
@@ -1422,5 +1435,15 @@ in {
         assert_lacks(out, "the following new units were started:")
         machine.succeed("systemctl start testservice.service")
         machine.succeed("echo 1 > /proc/sys/vm/panic_on_oom")  # disallow OOMing
+
+    with subtest("dbus reloads"):
+        out = switch_to_specialisation("${machine}", "")
+        out = switch_to_specialisation("${machine}", "dbusReload")
+        assert_lacks(out, "stopping the following units:")
+        assert_lacks(out, "NOT restarting the following changed units:")
+        assert_contains(out, "reloading the following units: ${dbusService}\n")
+        assert_lacks(out, "\nrestarting the following units:")
+        assert_lacks(out, "\nstarting the following units:")
+        assert_lacks(out, "the following new units were started:")
   '';
 })
