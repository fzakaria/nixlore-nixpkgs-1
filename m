From: =?utf-8?q?Jo=C3=A3o_Nogueira?= <22820003+c4f3z1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.rush: refactor
Date: Sat, 26 Apr 2025 14:18:01 +0000
Message-ID: <402045.patch.e10ff6f67369@nixpkgs.nixlore.dev>
In-Reply-To: <402045@nixpkgs.nixlore.dev>
References: <402045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402045/commits/e10ff6f67369e47e7ed51c918ef0cb89f6cb1645
X-GitHub-Login: c4f3z1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Reuse SSH keys from `nixosTests.initrd-network-ssh`;
- Improve tested scenarios;
---
 nixos/tests/rush.nix | 84 ++++++++++++++++++++++++++++----------------
 1 file changed, 53 insertions(+), 31 deletions(-)

diff --git a/nixos/tests/rush.nix b/nixos/tests/rush.nix
index 0fcd87d15f58..2d3811500a3e 100644
--- a/nixos/tests/rush.nix
+++ b/nixos/tests/rush.nix
@@ -1,8 +1,4 @@
 { pkgs, ... }:
-let
-  inherit (import ./ssh-keys.nix pkgs) snakeOilEd25519PrivateKey snakeOilEd25519PublicKey;
-  username = "nix-remote-builder";
-in
 {
   name = "rush";
   meta = { inherit (pkgs.rush.meta) maintainers platforms; };
@@ -12,31 +8,60 @@ in
       { ... }:
       {
         nix.settings.extra-experimental-features = [ "nix-command" ];
+
+        environment.etc."profiles/per-user/root/.ssh/id_ed25519" = {
+          mode = "0400";
+          source = ./initrd-network-ssh/id_ed25519;
+        };
+
+        programs.ssh = {
+          extraConfig = "IdentityFile /etc/profiles/per-user/%u/.ssh/id_ed25519";
+          knownHosts.server.publicKeyFile = ./initrd-network-ssh/ssh_host_ed25519_key.pub;
+        };
       };
 
     server =
       { config, ... }:
       {
-        nix.settings.trusted-users = [ "${username}" ];
+        environment.etc."ssh/ssh_host_ed25519_key" = {
+          mode = "0400";
+          source = ./initrd-network-ssh/ssh_host_ed25519_key;
+        };
+
+        nix.settings = {
+          extra-experimental-features = [ "nix-command" ];
+          trusted-users = [ "test" ];
+        };
 
         programs.rush = {
           enable = true;
-          global = "debug 1";
+
+          global = ''
+            debug 1
+            sleep-time 0
+          '';
 
           rules = {
-            daemon = ''
+            accounting = ''
+              acct on
+              clrenv
+              keepenv SSH_*
+              fall-through
+            '';
+
+            nix-ssh-ng = ''
+              match $user == "test"
               match $# == 2
               match $0 == "nix-daemon"
-              match $1 == "--stdio"
-              match $user == "${username}"
+              match $1 in ("--help" "--stdio")
+              set command = "nix daemon $1"
               chdir "${config.nix.package}/bin"
             '';
 
-            whoami = ''
-              match $# == 1
-              match $0 == "whoami"
-              match $user == "${username}"
-              chdir "${dirOf config.environment.usrbinenv}"
+            rush = ''
+              match $user == "test"
+              match $0 in ("rushlast" "rushwho")
+              chdir "${config.programs.rush.package}/bin"
             '';
           };
         };
@@ -45,7 +70,7 @@ in
           enable = true;
 
           extraConfig = ''
-            Match User ${username}
+            Match User test
               AllowAgentForwarding no
               AllowTcpForwarding no
               PermitTTY no
@@ -56,13 +81,13 @@ in
         };
 
         users = {
-          groups."${username}" = { };
+          groups.test = { };
 
-          users."${username}" = {
+          users.test = {
             inherit (config.programs.rush) shell;
-            group = "${username}";
+            group = "test";
             isSystemUser = true;
-            openssh.authorizedKeys.keys = [ snakeOilEd25519PublicKey ];
+            openssh.authorizedKeys.keyFiles = [ ./initrd-network-ssh/id_ed25519.pub ];
           };
         };
       };
@@ -71,18 +96,15 @@ in
   testScript = ''
     start_all()
 
-    client.succeed("mkdir -m 700 /root/.ssh")
-    client.succeed("cat '${snakeOilEd25519PrivateKey}' | tee /root/.ssh/id_ed25519")
-    client.succeed("chmod 600 /root/.ssh/id_ed25519")
-
-    server.wait_for_unit("sshd")
-
-    client.succeed("ssh-keyscan -H server | tee -a /root/.ssh/known_hosts")
-
-    client.succeed("ssh ${username}@server -- whoami")
-    client.succeed("nix store info --store 'ssh-ng://${username}@server'")
+    with subtest("server-side"):
+      server.fail("rush -c 'nix-daemon --help'")
+      server.fail("rush -c 'rushlast'")
+      server.succeed("su -u test -c 'nix-daemon --help'")
+      server.succeed("su -u test -c 'rushlast'")
 
-    client.fail("ssh ${username}@server -- date")
-    client.fail("nix store info --store 'ssh://${username}@server'")
+    with subtest("client-side"):
+      server.wait_for_unit("sshd")
+      client.fail("nix store info --store 'ssh://test@server'")
+      client.succeed("nix store info --store 'ssh-ng://test@server'")
   '';
 }
