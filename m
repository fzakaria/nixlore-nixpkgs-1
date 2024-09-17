From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos-rebuild: move $SSHOPTS declaration after fun definitions
Date: Tue, 17 Sep 2024 17:56:08 +0000
Message-ID: <342596.patch.0c5367161c56@nixpkgs.nixlore.dev>
In-Reply-To: <342596@nixpkgs.nixlore.dev>
References: <342596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342596/commits/0c5367161c560f5e3dd10021182630a0dafdf258
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I tried to update a node with a specific ssh key using the ssh `-i`
flag. It threw an error:

```
Permission denied (publickey)
```

But the path and key were correct, I could connect via ssh directly. The
problem is that in #283634 we have started running the remote command to
get the hostname, but $SSHOPTS is declared below that line, causing them
to be ignored.
---
 nixos/tests/nixos-rebuild-target-host.nix     | 21 ++++++++++
 .../linux/nixos-rebuild/nixos-rebuild.sh      | 39 +++++++++----------
 2 files changed, 40 insertions(+), 20 deletions(-)

diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
index 0e4c3e5f3999..4e220f213689 100644
--- a/nixos/tests/nixos-rebuild-target-host.nix
+++ b/nixos/tests/nixos-rebuild-target-host.nix
@@ -77,6 +77,18 @@
         StrictHostKeyChecking=no
       '';
 
+      sshConfigNoPass = builtins.toFile "ssh.conf" ''
+        UserKnownHostsFile=/dev/null
+        StrictHostKeyChecking=no
+        PasswordAuthentication=no
+        KbdInteractiveAuthentication=no
+      '';
+
+      sshOpts = toString [
+        "-i"
+        "/root/.ssh/id_ssh_opts"
+      ];
+
       targetConfigJSON = hostPkgs.writeText "target-configuration.json"
         (builtins.toJSON nodes.target.system.build.targetConfig);
 
@@ -111,6 +123,7 @@
 
       deployer.wait_until_succeeds("ping -c1 target")
       deployer.succeed("install -Dm 600 ${nodes.deployer.system.build.privateKey} ~root/.ssh/id_ecdsa")
+      deployer.succeed("install -Dm 600 ${nodes.deployer.system.build.privateKey} /root/.ssh/id_ssh_opts")
       deployer.succeed("install ${sshConfig} ~root/.ssh/config")
 
       target.succeed("nixos-generate-config")
@@ -145,5 +158,13 @@
         tmp_dir = "/var/folder/veryveryveryveryverylongpathnamethatdoesnotworkwithcontrolpath"
         deployer.succeed(f"mkdir -p {tmp_dir}")
         deployer.succeed(f"TMPDIR={tmp_dir} nixos-rebuild switch -I nixos-config=/root/configuration-1.nix --target-host root@target &>/dev/console")
+        target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
+        assert target_hostname == "config-1-deployed", f"{target_hostname=}"
+
+      # This removes the ssh private key and changes ssh_config
+      with subtest("Deploy with NIX_SSHOPTS variable"):
+        deployer.succeed("rm -f ~root/.ssh/id_ecdsa")
+        deployer.succeed("install ${sshConfigNoPass} ~root/.ssh/config")
+        deployer.succeed("NIX_SSHOPTS='${sshOpts}' nixos-rebuild switch -I nixos-config=/root/configuration-2.nix --target-host root@target &>/dev/console")
     '';
 }
diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 1ab5c8346f33..1cdd6aaf25df 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -370,6 +370,25 @@ nixFlakeBuild() {
     fi
 }
 
+# See cleanup function below
+tmpDir=$(mktemp -t -d nixos-rebuild.XXXXXX)
+
+if [[ ${#tmpDir} -ge 60 ]]; then
+    # Very long tmp dirs lead to "too long for Unix domain socket"
+    # SSH ControlPath errors. Especially macOS sets long TMPDIR paths.
+    rmdir "$tmpDir"
+    tmpDir=$(TMPDIR= mktemp -t -d nixos-rebuild.XXXXXX)
+fi
+
+cleanup() {
+    for ctrl in "$tmpDir"/ssh-*; do
+        ssh -o ControlPath="$ctrl" -O exit dummyhost 2>/dev/null || true
+    done
+    rm -rf "$tmpDir"
+}
+trap cleanup EXIT
+
+SSHOPTS="$NIX_SSHOPTS -o ControlMaster=auto -o ControlPath=$tmpDir/ssh-%n -o ControlPersist=60"
 
 if [ -z "$action" ]; then showSyntax; fi
 
@@ -450,24 +469,6 @@ if [[ ! -z "$specialisation" && ! "$action" = switch && ! "$action" = test ]]; t
     exit 1
 fi
 
-tmpDir=$(mktemp -t -d nixos-rebuild.XXXXXX)
-
-if [[ ${#tmpDir} -ge 60 ]]; then
-    # Very long tmp dirs lead to "too long for Unix domain socket"
-    # SSH ControlPath errors. Especially macOS sets long TMPDIR paths.
-    rmdir "$tmpDir"
-    tmpDir=$(TMPDIR= mktemp -t -d nixos-rebuild.XXXXXX)
-fi
-
-cleanup() {
-    for ctrl in "$tmpDir"/ssh-*; do
-        ssh -o ControlPath="$ctrl" -O exit dummyhost 2>/dev/null || true
-    done
-    rm -rf "$tmpDir"
-}
-trap cleanup EXIT
-
-
 # Re-execute nixos-rebuild from the Nixpkgs tree.
 if [[ -z $_NIXOS_REBUILD_REEXEC && -n $canRun && -z $fast ]]; then
     if [[ -z $buildingAttribute ]]; then
@@ -510,8 +511,6 @@ if [ "$action" = edit ]; then
     exit 1
 fi
 
-SSHOPTS="$NIX_SSHOPTS -o ControlMaster=auto -o ControlPath=$tmpDir/ssh-%n -o ControlPersist=60"
-
 # First build Nix, since NixOS may require a newer version than the
 # current one.
 if [[ -n "$rollback" || "$action" = dry-build ]]; then
