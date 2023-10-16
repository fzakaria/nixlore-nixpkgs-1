From: "Matt Schreiber" <tomeon@dogea.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/users-groups: test user lingering management
Date: Mon, 16 Oct 2023 04:06:05 +0000
Message-ID: <261319.patch.5ea855cb201c@nixpkgs.nixlore.dev>
In-Reply-To: <261319@nixpkgs.nixlore.dev>
References: <261319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261319/commits/5ea855cb201c2ecf91b1e6b0456f97b392eb41a0
X-GitHub-Login: tomeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix      |   1 +
 nixos/tests/user-lingering.nix | 162 +++++++++++++++++++++++++++++++++
 2 files changed, 163 insertions(+)
 create mode 100644 nixos/tests/user-lingering.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c01da895fbbc..fd42b3cd4496 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1423,6 +1423,7 @@ in
   user-expiry = runTest ./user-expiry.nix;
   user-home-mode = handleTest ./user-home-mode.nix { };
   ustreamer = handleTest ./ustreamer.nix { };
+  user-lingering = handleTest ./user-lingering.nix { };
   uwsgi = handleTest ./uwsgi.nix { };
   v2ray = handleTest ./v2ray.nix { };
   varnish60 = runTest {
diff --git a/nixos/tests/user-lingering.nix b/nixos/tests/user-lingering.nix
new file mode 100644
index 000000000000..9875191746f4
--- /dev/null
+++ b/nixos/tests/user-lingering.nix
@@ -0,0 +1,162 @@
+# Test user lingering management (`man 1 loginctl`).
+
+import ./make-test-python.nix (
+  { pkgs, lib, ... }:
+  {
+    name = "user-lingering";
+    meta.maintainers = with lib.maintainers; [ tomeon ];
+
+    nodes.machine =
+      { config, ... }:
+      let
+        common = {
+          users.users = {
+            yes-linger = {
+              isNormalUser = true;
+              linger = true;
+            };
+
+            no-linger = {
+              isNormalUser = true;
+              linger = false;
+            };
+          };
+        };
+      in
+      {
+        # Stop this service in order to isolate the lingering-management logic
+        # in `update-users-groups.pl`.
+        systemd.services.linger-users.enable = false;
+
+        specialisation.mutable.configuration = lib.mkMerge [
+          common
+          { users.mutableUsers = true; }
+        ];
+
+        specialisation.immutable.configuration = lib.mkMerge [
+          common
+          { users.mutableUsers = false; }
+        ];
+
+        specialisation.removed-mutable.configuration = {
+          users.mutableUsers = true;
+        };
+
+        specialisation.removed-immutable.configuration = {
+          users.mutableUsers = false;
+        };
+      };
+
+    testScript = ''
+      machine.start()
+      machine.wait_for_unit("default.target")
+
+      def manageLinger(user, mode, host=machine):
+          return host.succeed(f"loginctl {mode} {user}")
+
+      def disableLinger(user, host=machine):
+          return manageLinger(user, "disable-linger", host=host)
+
+      def enableLinger(user, host=machine):
+          return manageLinger(user, "enable-linger", host=host)
+
+      def lingerDirOf(user):
+          return f"/var/lib/systemd/linger/{user}"
+
+      def lingerDirPresent(user, host=machine):
+          return host.succeed(f"test -e {lingerDirOf(user)}")
+
+      def lingerDirAbsent(user, host=machine):
+          return host.fail(f"test -e {lingerDirOf(user)}")
+
+      def prepLingering():
+          disableLinger("yes-linger")
+          enableLinger("no-linger")
+          lingerDirAbsent("yes-linger")
+          lingerDirPresent("no-linger")
+
+      with subtest("Lingering settings for new users are enforced in mutable mode"):
+          lingerDirAbsent("yes-linger")
+          lingerDirAbsent("no-linger")
+          machine.succeed(
+              "/run/booted-system/specialisation/mutable/bin/switch-to-configuration test"
+          )
+          lingerDirPresent("yes-linger")
+          lingerDirAbsent("no-linger")
+
+      with subtest("Lingering settings are enforced in immutable mode"):
+          prepLingering()
+          machine.succeed(
+              "/run/booted-system/specialisation/immutable/bin/switch-to-configuration test"
+          )
+          lingerDirPresent("yes-linger")
+          lingerDirAbsent("no-linger")
+
+      with subtest("Lingering settings for existing users are left untouched in mutable mode"):
+          prepLingering()
+          machine.succeed(
+              "/run/booted-system/specialisation/mutable/bin/switch-to-configuration test"
+          )
+          lingerDirAbsent("yes-linger")
+          lingerDirPresent("no-linger")
+
+      with subtest("dry-activation does not change lingering settings"):
+          prepLingering()
+          machine.succeed(
+              "/run/booted-system/specialisation/immutable/bin/switch-to-configuration dry-activate"
+          )
+          lingerDirAbsent("yes-linger")
+          lingerDirPresent("no-linger")
+
+      with subtest("Removing declarative user accounts in immutable mode disables lingering for those users"):
+          machine.succeed(
+              "/run/booted-system/specialisation/immutable/bin/switch-to-configuration test"
+          )
+          enableLinger("no-linger")
+          lingerDirPresent("no-linger")
+          machine.succeed(
+              "/run/booted-system/specialisation/removed-immutable/bin/switch-to-configuration test"
+          )
+          lingerDirAbsent("yes-linger")
+          lingerDirAbsent("no-linger")
+
+      with subtest("Removing declarative user accounts in mutable mode disables lingering for those users"):
+          machine.succeed(
+              "/run/booted-system/specialisation/immutable/bin/switch-to-configuration test"
+          )
+          enableLinger("no-linger")
+          lingerDirPresent("no-linger")
+          machine.succeed(
+              "/run/booted-system/specialisation/removed-mutable/bin/switch-to-configuration test"
+          )
+          lingerDirAbsent("yes-linger")
+          lingerDirAbsent("no-linger")
+
+      with subtest("Removing non-declarative user accounts in immutable mode disables lingering for those users"):
+          user = "extra-linger"
+          machine.succeed(
+              "/run/booted-system/specialisation/immutable/bin/switch-to-configuration test"
+          )
+          machine.succeed(f"useradd {user}")
+          enableLinger(user)
+          lingerDirPresent(user)
+          machine.succeed(
+              "/run/booted-system/specialisation/immutable/bin/switch-to-configuration test"
+          )
+          lingerDirAbsent(user)
+
+      with subtest("Applying user configuration in mutable mode does not disable lingering for non-declarative users"):
+          user = "extra-linger"
+          machine.succeed(
+              "/run/booted-system/specialisation/immutable/bin/switch-to-configuration test"
+          )
+          machine.succeed(f"useradd {user}")
+          enableLinger(user)
+          lingerDirPresent(user)
+          machine.succeed(
+              "/run/booted-system/specialisation/removed-mutable/bin/switch-to-configuration test"
+          )
+          lingerDirPresent(user)
+    '';
+  }
+)
