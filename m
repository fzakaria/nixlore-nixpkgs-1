From: "Tom Butler" <tom@r.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: allow specifying the default home directory
Date: Sun, 08 Jun 2025 18:44:25 +0000
Message-ID: <415086.patch.cfce4d4d4e06@nixpkgs.nixlore.dev>
In-Reply-To: <415086@nixpkgs.nixlore.dev>
References: <415086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415086/commits/cfce4d4d4e06b3d4fb018ecc47800829ee496cd0
X-GitHub-Login: TRPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix  | 26 +++++++++++++++++-
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/default-home-directory.nix | 38 ++++++++++++++++++++++++++
 3 files changed, 64 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/default-home-directory.nix

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 845f9fdaf68e..fb0b55e4405d 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -401,7 +401,7 @@ let
         (mkIf config.isNormalUser {
           group = mkDefault "users";
           createHome = mkDefault true;
-          home = mkDefault "/home/${config.name}";
+          home = mkDefault "/${cfg.defaultHomeDirectory}/${config.name}";
           homeMode = mkDefault "700";
           useDefaultShell = mkDefault true;
           isSystemUser = mkDefault false;
@@ -621,6 +621,30 @@ in {
       '';
     };
 
+    users.defaultHomeDirectory = mkOption {
+      type = types.str;
+      default = "/home";
+      description = ''
+        The default directory normal user's home folders are created in. Defaults to /home and can be overriden
+        per user with e.g.
+
+        ```
+        users.defaultHomeDirectory = "/users";
+
+
+        # Alice gets a home of /users/alice
+        users.users.alice = {
+          isNormalUser = true;
+        };
+
+        # Bob gets a home of /remote/home/bob
+        users.users.bob = {
+          home = "/remote/home/bob";
+        };
+        ```
+      '';
+    };
+
     # systemd initrd
     boot.initrd.systemd.users = mkOption {
       description = ''
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6f941cc254ad..3ff663c809f9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -258,6 +258,7 @@ in {
   ddns-updater = handleTest ./ddns-updater.nix {};
   deconz = handleTest ./deconz.nix {};
   deepin = handleTest ./deepin.nix {};
+  default-home-directory = handleTest ./default-home-directory.nix {};
   deluge = handleTest ./deluge.nix {};
   dendrite = handleTest ./matrix/dendrite.nix {};
   dependency-track = handleTest ./dependency-track.nix {};
diff --git a/nixos/tests/default-home-directory.nix b/nixos/tests/default-home-directory.nix
new file mode 100644
index 000000000000..82a91105854a
--- /dev/null
+++ b/nixos/tests/default-home-directory.nix
@@ -0,0 +1,38 @@
+import ./make-test-python.nix ({ lib, ... }: {
+  name = "user-home-mode";
+  meta = with lib.maintainers; { maintainers = [ fbeffa ]; };
+
+  nodes.machine = {
+    users.defaultHomeDirectory = "/users";
+
+    users.users.alice = {
+      initialPassword = "pass1";
+      isNormalUser = true;
+    };
+    users.users.bob = {
+      initialPassword = "pass2";
+      isNormalUser = true;
+      homeMode = "750";
+    };
+    users.users.carol = {
+      initialPassword = "pass3";
+      isNormalUser = true;
+      createHome = true;
+      home = "/home/carol";
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("getty@tty1.service")
+    machine.wait_until_tty_matches("1", "login: ")
+    machine.send_chars("alice\n")
+    machine.wait_until_tty_matches("1", "Password: ")
+    machine.send_chars("pass1\n")
+    machine.succeed('[ "$(stat -c %a /users)" == "755" ]')
+    machine.succeed('[ "$(stat -c %a /users/alice)" == "700" ]')
+    machine.succeed('[ "$(stat -c %a /users/bob)" == "750" ]')
+    machine.succeed('[ "$(stat -c %a /home)" == "755" ]')
+    machine.succeed('[ "$(stat -c %a /home/carol)" == "700" ]')
+  '';
+})
