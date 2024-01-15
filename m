From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP
Date: Mon, 15 Jan 2024 12:41:07 +0000
Message-ID: <281130.patch.ef3ff92e30db@nixpkgs.nixlore.dev>
In-Reply-To: <281130@nixpkgs.nixlore.dev>
References: <281130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281130/commits/ef3ff92e30db71d6d148b9eff4b603231dbfa573
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nixos-rebuild-target-host.nix     | 32 +++++++++++++++++--
 .../linux/nixos-rebuild/nixos-rebuild.sh      | 11 +++++++
 2 files changed, 40 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
index 8d60b788abf3..0571c6907139 100644
--- a/nixos/tests/nixos-rebuild-target-host.nix
+++ b/nixos/tests/nixos-rebuild-target-host.nix
@@ -26,6 +26,23 @@ import ./make-test-python.nix ({ pkgs, ... }: {
       system.build.publicKey = snakeOilPublicKey;
     };
 
+    builder = { nodes, lib, ... }: {
+      nix.settings = {
+        substituters = lib.mkForce [ ];
+        hashed-mirrors = null;
+        connect-timeout = 1;
+      };
+
+      system.includeBuildDependencies = true;
+
+      services.openssh.enable = true;
+      users.users.root.openssh.authorizedKeys.keys = [ nodes.deployer.system.build.publicKey ];
+      virtualisation = {
+        cores = 2;
+        memorySize = 2048;
+      };
+    };
+
     target = { nodes, lib, ... }: let
       targetConfig = {
         documentation.enable = false;
@@ -65,7 +82,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
   testScript = { nodes, ... }:
     let
       sshConfig = builtins.toFile "ssh.conf" ''
-        UserKnownHostsFile=/dev/null
+        # UserKnownHostsFile=/dev/null
         StrictHostKeyChecking=no
       '';
 
@@ -99,14 +116,23 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     in
     ''
       start_all()
-      target.wait_for_open_port(22)
 
       deployer.wait_until_succeeds("ping -c1 target")
       deployer.succeed("install -Dm 600 ${nodes.deployer.system.build.privateKey} ~root/.ssh/id_ecdsa")
       deployer.succeed("install ${sshConfig} ~root/.ssh/config")
 
+      builder.wait_for_open_port(22)
+      # Nix needs a host key for the builder.
+      # nixos-rebuild otoh can be configured with an ssh config, because that's
+      # not behind nix-daemon.
+      deployer.succeed("ssh-keyscan builder >> ~root/.ssh/known_hosts")
+
       target.succeed("nixos-generate-config")
+      target.wait_for_open_port(22)
       deployer.succeed("scp alice@target:/etc/nixos/hardware-configuration.nix /root/hardware-configuration.nix")
+      deployer.succeed("cat ~root/.ssh/known_hosts >&2")
+      deployer.succeed("""echo "~ is" ~  " and ~root is " ~root >&2""")
+      deployer.succeed("find /root >&2")
 
       deployer.copy_from_host("${configFile "config-1-deployed"}", "/root/configuration-1.nix")
       deployer.copy_from_host("${configFile "config-2-deployed"}", "/root/configuration-2.nix")
@@ -119,7 +145,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
 
       # This test also ensures that sudo is not called without --use-remote-sudo
       with subtest("Deploy to root@target"):
-        deployer.succeed("nixos-rebuild switch -I nixos-config=/root/configuration-1.nix --target-host root@target &>/dev/console")
+        deployer.succeed("nixos-rebuild switch -I nixos-config=/root/configuration-1.nix --target-host root@target --build-host builder &>/dev/console")
         target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
         assert target_hostname == "config-1-deployed", f"{target_hostname=}"
 
diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 006b5db6320c..db1ecd82911f 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -7,6 +7,13 @@ set -e
 set -o pipefail
 shopt -s inherit_errexit
 
+setx() {
+    set -x
+    PS4='+ ${BASH_SOURCE[0]-$0}:$LINENO: '
+}
+# feel free to uncomment if you're working on tests etc
+setx
+
 export PATH=@path@:$PATH
 
 showSyntax() {
@@ -86,6 +93,10 @@ while [ "$#" -gt 0 ]; do
         extraBuildFlags+=("$i")
         ;;
       --verbose|-v|-vv|-vvv|-vvvv|-vvvvv)
+        # at two verbosity levels or more we enable setx
+        # if [[ "${verboseScript:-false}" = true -o "$i" = -vv -o "$i" = -vvv -o "$i" = -vvvv -o "$i" = -vvvvv ]]; then
+        #     set  x
+        #  fi
         verboseScript="true"
         extraBuildFlags+=("$i")
         ;;
