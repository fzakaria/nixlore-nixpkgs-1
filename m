From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] initrd-network: add /etc/hosts to initrd as well
Date: Tue, 14 May 2024 10:54:36 +0000
Message-ID: <311624.patch.2dff4ede3aa5@nixpkgs.nixlore.dev>
In-Reply-To: <311624@nixpkgs.nixlore.dev>
References: <311624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311624/commits/2dff4ede3aa5565ae8fcf8a50e527b0e367bed53
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/initrd-network.nix | 6 ++++++
 nixos/tests/systemd-initrd-networkd-ssh.nix  | 3 +++
 2 files changed, 9 insertions(+)

diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
index 179297619367..86418937b562 100644
--- a/nixos/modules/system/boot/initrd-network.nix
+++ b/nixos/modules/system/boot/initrd-network.nix
@@ -160,6 +160,12 @@ in
       )
     );
 
+    # Ensure that /etc/hosts is available like on the final system;
+    # this is useful especially for the test driver, where hosts
+    # entries are injected for the other nodes in the test network.
+    boot.initrd.systemd.contents."/etc/hosts".source = config.environment.etc.hosts.source;
+    boot.initrd.extraFiles."/etc/hosts".source = config.environment.etc.hosts.source;
+
     boot.initrd.postMountCommands =
       mkIf (cfg.flushBeforeStage2 && !config.boot.initrd.systemd.enable)
         ''
diff --git a/nixos/tests/systemd-initrd-networkd-ssh.nix b/nixos/tests/systemd-initrd-networkd-ssh.nix
index 9805689be4aa..47b375309935 100644
--- a/nixos/tests/systemd-initrd-networkd-ssh.nix
+++ b/nixos/tests/systemd-initrd-networkd-ssh.nix
@@ -11,6 +11,7 @@ import ./make-test-python.nix (
           testing.initrdBackdoor = true;
           boot.initrd.systemd.enable = true;
           boot.initrd.systemd.contents."/etc/msg".text = "foo";
+          boot.initrd.systemd.extraBin.ping = "${pkgs.iputils}/bin/ping";
           boot.initrd.network = {
             enable = true;
             ssh = {
@@ -52,6 +53,8 @@ import ./make-test-python.nix (
       with client.nested("waiting for SSH server to come up"):
           retry(ssh_is_up)
 
+      # Ensure that the server can resolve hosts in initrd
+      server.succeed("ping -c1 client")
       msg = client.succeed(
           "ssh -i /etc/sshKey -o UserKnownHostsFile=/etc/knownHosts server 'cat /etc/msg'"
       )
