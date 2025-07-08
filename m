From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.google-oslogin: handleTest -> runTest
Date: Tue, 08 Jul 2025 16:27:28 +0000
Message-ID: <423526.patch.cdab66d5b896@nixpkgs.nixlore.dev>
In-Reply-To: <423526@nixpkgs.nixlore.dev>
References: <423526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423526/commits/cdab66d5b896347e796c009878f75a0930e28d85
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix              |   2 +-
 nixos/tests/google-oslogin/default.nix | 137 +++++++++++++------------
 2 files changed, 71 insertions(+), 68 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4fd1c64693ac..858750e9d81c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -613,7 +613,7 @@ in
   gokapi = runTest ./gokapi.nix;
   gollum = runTest ./gollum.nix;
   gonic = runTest ./gonic.nix;
-  google-oslogin = handleTest ./google-oslogin { };
+  google-oslogin = runTest ./google-oslogin;
   gopro-tool = runTest ./gopro-tool.nix;
   goss = runTest ./goss.nix;
   gotenberg = runTest ./gotenberg.nix;
diff --git a/nixos/tests/google-oslogin/default.nix b/nixos/tests/google-oslogin/default.nix
index e309f0245b50..2e4488393e9b 100644
--- a/nixos/tests/google-oslogin/default.nix
+++ b/nixos/tests/google-oslogin/default.nix
@@ -1,78 +1,81 @@
-import ../make-test-python.nix (
-  { pkgs, ... }:
-  let
-    inherit (import ./../ssh-keys.nix pkgs)
-      snakeOilPrivateKey
-      snakeOilPublicKey
-      ;
+{
+  lib,
+  pkgs,
+  hostPkgs,
+  ...
+}:
+let
+  inherit (import ./../ssh-keys.nix hostPkgs)
+    snakeOilPrivateKey
+    snakeOilPublicKey
+    ;
 
-    # don't check host keys or known hosts, use the snakeoil ssh key
-    ssh-config = builtins.toFile "ssh.conf" ''
-      UserKnownHostsFile=/dev/null
-      StrictHostKeyChecking=no
-      IdentityFile=~/.ssh/id_snakeoil
-    '';
-  in
-  {
-    name = "google-oslogin";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ ];
-    };
+  # don't check host keys or known hosts, use the snakeoil ssh key
+  ssh-config = builtins.toFile "ssh.conf" ''
+    UserKnownHostsFile=/dev/null
+    StrictHostKeyChecking=no
+    IdentityFile=~/.ssh/id_snakeoil
+  '';
+in
+{
+  name = "google-oslogin";
+  meta = with lib.maintainers; {
+    maintainers = [ ];
+  };
 
-    nodes = {
-      # the server provides both the the mocked google metadata server and the ssh server
-      server = (import ./server.nix pkgs);
+  nodes = {
+    # the server provides both the the mocked google metadata server and the ssh server
+    server = ./server.nix;
 
-      client = { ... }: { };
-    };
-    testScript = ''
-      MOCKUSER = "mockuser_nixos_org"
-      MOCKADMIN = "mockadmin_nixos_org"
-      start_all()
+    client = { ... }: { };
+  };
+  testScript = ''
+    MOCKUSER = "mockuser_nixos_org"
+    MOCKADMIN = "mockadmin_nixos_org"
+    start_all()
 
-      server.wait_for_unit("mock-google-metadata.service")
-      server.wait_for_open_port(80)
+    server.wait_for_unit("mock-google-metadata.service")
+    server.wait_for_open_port(80)
 
-      # mockserver should return a non-expired ssh key for both mockuser and mockadmin
-      server.succeed(
-          f'${pkgs.google-guest-oslogin}/bin/google_authorized_keys {MOCKUSER} | grep -q "${snakeOilPublicKey}"'
-      )
-      server.succeed(
-          f'${pkgs.google-guest-oslogin}/bin/google_authorized_keys {MOCKADMIN} | grep -q "${snakeOilPublicKey}"'
-      )
+    # mockserver should return a non-expired ssh key for both mockuser and mockadmin
+    server.succeed(
+        f'${pkgs.google-guest-oslogin}/bin/google_authorized_keys {MOCKUSER} | grep -q "${snakeOilPublicKey}"'
+    )
+    server.succeed(
+        f'${pkgs.google-guest-oslogin}/bin/google_authorized_keys {MOCKADMIN} | grep -q "${snakeOilPublicKey}"'
+    )
 
-      # install snakeoil ssh key on the client, and provision .ssh/config file
-      client.succeed("mkdir -p ~/.ssh")
-      client.succeed(
-          "cat ${snakeOilPrivateKey} > ~/.ssh/id_snakeoil"
-      )
-      client.succeed("chmod 600 ~/.ssh/id_snakeoil")
-      client.succeed("cp ${ssh-config} ~/.ssh/config")
+    # install snakeoil ssh key on the client, and provision .ssh/config file
+    client.succeed("mkdir -p ~/.ssh")
+    client.succeed(
+        "cat ${snakeOilPrivateKey} > ~/.ssh/id_snakeoil"
+    )
+    client.succeed("chmod 600 ~/.ssh/id_snakeoil")
+    client.succeed("cp ${ssh-config} ~/.ssh/config")
 
-      client.wait_for_unit("network.target")
-      server.wait_for_unit("sshd.service")
+    client.wait_for_unit("network.target")
+    server.wait_for_unit("sshd.service")
 
-      # we should not be able to connect as non-existing user
-      client.fail("ssh ghost@server 'true'")
+    # we should not be able to connect as non-existing user
+    client.fail("ssh ghost@server 'true'")
 
-      # we should be able to connect as mockuser
-      client.succeed(f"ssh {MOCKUSER}@server 'true'")
-      # but we shouldn't be able to sudo
-      client.fail(
-          f"ssh {MOCKUSER}@server '/run/wrappers/bin/sudo /run/current-system/sw/bin/id' | grep -q 'root'"
-      )
+    # we should be able to connect as mockuser
+    client.succeed(f"ssh {MOCKUSER}@server 'true'")
+    # but we shouldn't be able to sudo
+    client.fail(
+        f"ssh {MOCKUSER}@server '/run/wrappers/bin/sudo /run/current-system/sw/bin/id' | grep -q 'root'"
+    )
 
-      # we should also be able to log in as mockadmin
-      client.succeed(f"ssh {MOCKADMIN}@server 'true'")
-      # pam_oslogin_admin.so should now have generated a sudoers file
-      server.succeed(
-          f"find /run/google-sudoers.d | grep -q '/run/google-sudoers.d/{MOCKADMIN}'"
-      )
+    # we should also be able to log in as mockadmin
+    client.succeed(f"ssh {MOCKADMIN}@server 'true'")
+    # pam_oslogin_admin.so should now have generated a sudoers file
+    server.succeed(
+        f"find /run/google-sudoers.d | grep -q '/run/google-sudoers.d/{MOCKADMIN}'"
+    )
 
-      # and we should be able to sudo
-      client.succeed(
-          f"ssh {MOCKADMIN}@server '/run/wrappers/bin/sudo /run/current-system/sw/bin/id' | grep -q 'root'"
-      )
-    '';
-  }
-)
+    # and we should be able to sudo
+    client.succeed(
+        f"ssh {MOCKADMIN}@server '/run/wrappers/bin/sudo /run/current-system/sw/bin/id' | grep -q 'root'"
+    )
+  '';
+}
