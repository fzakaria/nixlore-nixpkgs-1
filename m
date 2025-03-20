From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] nixos/sshd: enable root ssh authorized_keys provisioning
Date: Thu, 20 Mar 2025 20:37:22 +0000
Message-ID: <391655.patch.0ea1aedc4d43@nixpkgs.nixlore.dev>
In-Reply-To: <391655@nixpkgs.nixlore.dev>
References: <391655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391655/commits/0ea1aedc4d43a2ad7521e344eb6806d9605ce861
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables provisioning of root ssh keys with systemd credentials
(e.g. passed in via smbios strings or kernel params)
---
 nixos/modules/services/networking/ssh/sshd.nix | 6 ++++++
 nixos/tests/openssh.nix                        | 3 ---
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 3bfa5a554731..42014f52aab8 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -560,6 +560,12 @@ in
         "ssh/sshd_config".source = sshconf;
       };
 
+    systemd.tmpfiles.settings."ssh-root-provision" = {
+      "/root"."d-" = { user = "root"; group = ":root"; mode = ":700"; };
+      "/root/.ssh"."d-" = { user = "root"; group = ":root"; mode = ":700"; };
+      "/root/.ssh/authorized_keys"."f^" = { user = "root"; group = ":root"; mode = ":600"; argument = "ssh.authorized_keys.root"; };
+    };
+
     systemd =
       {
         sockets.sshd = lib.mkIf cfg.startWhenNeeded {
diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index d420c482ca7f..92829001f2dd 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -174,7 +174,6 @@ in {
     server_lazy_socket.wait_for_unit("sshd.socket", timeout=30)
 
     with subtest("manual-authkey"):
-        client.succeed("mkdir -m 700 /root/.ssh")
         client.succeed(
             '${pkgs.openssh}/bin/ssh-keygen -t ed25519 -f /root/.ssh/id_ed25519 -N ""'
         )
@@ -184,9 +183,7 @@ in {
         public_key = public_key.strip()
         client.succeed("chmod 600 /root/.ssh/id_ed25519")
 
-        server.succeed("mkdir -m 700 /root/.ssh")
         server.succeed("echo '{}' > /root/.ssh/authorized_keys".format(public_key))
-        server_lazy.succeed("mkdir -m 700 /root/.ssh")
         server_lazy.succeed("echo '{}' > /root/.ssh/authorized_keys".format(public_key))
 
         client.wait_for_unit("network.target")
