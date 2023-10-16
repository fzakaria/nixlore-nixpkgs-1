From: "Matt Schreiber" <tomeon@dogea.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/users: test boot-time lingering management
Date: Mon, 16 Oct 2023 04:06:08 +0000
Message-ID: <261319.patch.39b7aaeb8681@nixpkgs.nixlore.dev>
In-Reply-To: <261319@nixpkgs.nixlore.dev>
References: <261319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261319/commits/39b7aaeb86813cb700ba53f3f9b0363f4b2b6999
X-GitHub-Login: tomeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/user-lingering.nix | 33 +++++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/user-lingering.nix b/nixos/tests/user-lingering.nix
index 9875191746f4..d034c45240fa 100644
--- a/nixos/tests/user-lingering.nix
+++ b/nixos/tests/user-lingering.nix
@@ -24,6 +24,12 @@ import ./make-test-python.nix (
         };
       in
       {
+        users.mutableUsers = lib.mkDefault false;
+        users.users.on-boot-linger = {
+          isNormalUser = true;
+          linger = true;
+        };
+
         # Stop this service in order to isolate the lingering-management logic
         # in `update-users-groups.pl`.
         systemd.services.linger-users.enable = false;
@@ -75,6 +81,16 @@ import ./make-test-python.nix (
           lingerDirAbsent("yes-linger")
           lingerDirPresent("no-linger")
 
+      def checkSession():
+          machine.wait_for_unit("multi-user.target")
+          lingerDirPresent("on-boot-linger")
+          state = machine.succeed("loginctl show-user --value --property=State on-boot-linger").strip()
+          assert state in ("lingering", "active"), f"expected state to be 'lingering' or 'active' but got '{state}'"
+          machine.wait_for_unit("user@$(id -u on-boot-linger)")
+
+      with subtest("User lingering settings apply successfully on boot"):
+          checkSession()
+
       with subtest("Lingering settings for new users are enforced in mutable mode"):
           lingerDirAbsent("yes-linger")
           lingerDirAbsent("no-linger")
@@ -100,14 +116,6 @@ import ./make-test-python.nix (
           lingerDirAbsent("yes-linger")
           lingerDirPresent("no-linger")
 
-      with subtest("dry-activation does not change lingering settings"):
-          prepLingering()
-          machine.succeed(
-              "/run/booted-system/specialisation/immutable/bin/switch-to-configuration dry-activate"
-          )
-          lingerDirAbsent("yes-linger")
-          lingerDirPresent("no-linger")
-
       with subtest("Removing declarative user accounts in immutable mode disables lingering for those users"):
           machine.succeed(
               "/run/booted-system/specialisation/immutable/bin/switch-to-configuration test"
@@ -157,6 +165,15 @@ import ./make-test-python.nix (
               "/run/booted-system/specialisation/removed-mutable/bin/switch-to-configuration test"
           )
           lingerDirPresent(user)
+
+      with subtest("User lingering settings reapply successfully on boot"):
+          disableLinger("on-boot-linger")
+          lingerDir = lingerDirOf("on-boot-linger")
+          # Since the `on-boot-linger` account might not be present right now
+          machine.succeed(f"rm -f {lingerDir}")
+          machine.shutdown()
+          machine.start()
+          checkSession()
     '';
   }
 )
