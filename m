From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: fix nixos-rebuild-target-host
Date: Sat, 12 Dec 2026 12:52:59 +0000
Message-ID: <601330.patch.2dd1c0843b47@nixpkgs.nixlore.dev>
In-Reply-To: <601330@nixpkgs.nixlore.dev>
References: <601330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601330/commits/2dd1c0843b47fa9551b0fd2ef96483bfa3fef539
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nixos-rebuild-target-host.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
index 62df0932332a..509f46cffbd7 100644
--- a/nixos/tests/nixos-rebuild-target-host.nix
+++ b/nixos/tests/nixos-rebuild-target-host.nix
@@ -1,4 +1,4 @@
-{ hostPkgs, lib, ... }:
+{ hostPkgs, ... }:
 {
   name = "nixos-rebuild-target-host";
 
@@ -46,6 +46,9 @@
           documentation.enable = false;
           services.openssh.enable = true;
 
+          # Keep user managers alive between SSH sessions so activation can reload their units.
+          services.logind.settings.Login.UserStopDelaySec = "infinity";
+
           users.users.root.openssh.authorizedKeys.keys = [ nodes.deployer.system.build.publicKey ];
           users.users.alice.openssh.authorizedKeys.keys = [ nodes.deployer.system.build.publicKey ];
           users.users.bob.openssh.authorizedKeys.keys = [ nodes.deployer.system.build.publicKey ];
@@ -162,12 +165,12 @@
       # This test also ensures that sudo is not called without --sudo
       with subtest("Deploy to root@target"):
         deployer.succeed("nixos-rebuild switch -I nixos-config=/root/configuration-1.nix --target-host root@target &>/dev/console")
-        target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
+        target_hostname = deployer.succeed("ssh -n alice@target cat /etc/hostname").rstrip()
         assert target_hostname == "config-1-deployed", f"{target_hostname=}"
 
       with subtest("Deploy to alice@target with passwordless sudo"):
         deployer.succeed("nixos-rebuild switch -I nixos-config=/root/configuration-2.nix --target-host alice@target --sudo &>/dev/console")
-        target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
+        target_hostname = deployer.succeed("ssh -n alice@target cat /etc/hostname").rstrip()
         assert target_hostname == "config-2-deployed", f"{target_hostname=}"
 
       with subtest("Deploy to bob@target with password-based sudo"):
@@ -176,7 +179,7 @@
         deployer.wait_until_tty_matches("1", "password for bob")
         deployer.send_chars("${nodes.target.users.users.bob.password}\n")
         deployer.wait_until_tty_matches("1", "Done. The new configuration is /nix/store/.*config-3-deployed")
-        target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
+        target_hostname = deployer.succeed("ssh -n alice@target cat /etc/hostname").rstrip()
         assert target_hostname == "config-3-deployed", f"{target_hostname=}"
 
       with subtest("Deploy to bob@target with run0 and password"):
@@ -188,7 +191,7 @@
         deployer.wait_until_tty_matches("1", "\\[run0\\] password for bob@target")
         deployer.send_chars("${nodes.target.users.users.bob.password}\n")
         deployer.wait_until_tty_matches("1", "Done. The new configuration is /nix/store/.*config-4-deployed")
-        target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
+        target_hostname = deployer.succeed("ssh -n alice@target cat /etc/hostname").rstrip()
         assert target_hostname == "config-4-deployed", f"{target_hostname=}"
         # The target-arch agent is reachable at the stable sw/bin path.
         target.succeed("test -x /run/current-system/sw/bin/polkit-stdin-agent")
