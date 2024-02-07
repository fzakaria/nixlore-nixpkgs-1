From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/system/boot/initrd-ssh: remove scripted initrd support
Date: Wed, 07 Feb 2024 18:39:47 +0000
Message-ID: <287043.patch.3dd3f4f89861@nixpkgs.nixlore.dev>
In-Reply-To: <287043@nixpkgs.nixlore.dev>
References: <287043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287043/commits/3dd3f4f8986187fe4828d5b2829e38734b0a58c1
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/modules/system/boot/initrd-ssh.nix | 64 +++---------------------
 1 file changed, 6 insertions(+), 58 deletions(-)

diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
index 61e61f32bc5e..c0d1d3103ee4 100644
--- a/nixos/modules/system/boot/initrd-ssh.nix
+++ b/nixos/modules/system/boot/initrd-ssh.nix
@@ -5,10 +5,9 @@ with lib;
 let
 
   cfg = config.boot.initrd.network.ssh;
-  shell = if cfg.shell == null then "/bin/ash" else cfg.shell;
   inherit (config.programs.ssh) package;
 
-  enabled = let initrd = config.boot.initrd; in (initrd.network.enable || initrd.systemd.network.enable) && cfg.enable;
+  enabled = let initrd = config.boot.initrd; in initrd.systemd.network.enable && cfg.enable;
 
 in
 
@@ -164,68 +163,17 @@ in
           for instructions.
         '';
       }
+
+      {
+        assertion = config.boot.initrd.systemd.enable;
+        message = "You cannot use sshd in initrd without the systemd initrd, consider enabling `boot.initrd.systemd.enable`.";
+      }
     ];
 
     warnings = lib.optional (config.boot.initrd.systemd.enable && cfg.shell != null) ''
       Please set 'boot.initrd.systemd.users.root.shell' instead of 'boot.initrd.network.ssh.shell'
     '';
 
-    boot.initrd.extraUtilsCommands = mkIf (!config.boot.initrd.systemd.enable) ''
-      copy_bin_and_libs ${package}/bin/sshd
-      cp -pv ${pkgs.glibc.out}/lib/libnss_files.so.* $out/lib
-    '';
-
-    boot.initrd.extraUtilsCommandsTest = mkIf (!config.boot.initrd.systemd.enable) ''
-      # sshd requires a host key to check config, so we pass in the test's
-      tmpkey="$(mktemp initrd-ssh-testkey.XXXXXXXXXX)"
-      cp "${../../../tests/initrd-network-ssh/ssh_host_ed25519_key}" "$tmpkey"
-      # keys from Nix store are world-readable, which sshd doesn't like
-      chmod 600 "$tmpkey"
-      echo -n ${escapeShellArg sshdConfig} |
-        $out/bin/sshd -t -f /dev/stdin \
-        -h "$tmpkey"
-      rm "$tmpkey"
-    '';
-
-    boot.initrd.network.postCommands = mkIf (!config.boot.initrd.systemd.enable) ''
-      echo '${shell}' > /etc/shells
-      echo 'root:x:0:0:root:/root:${shell}' > /etc/passwd
-      echo 'sshd:x:1:1:sshd:/var/empty:/bin/nologin' >> /etc/passwd
-      echo 'passwd: files' > /etc/nsswitch.conf
-
-      mkdir -p /var/log /var/empty
-      touch /var/log/lastlog
-
-      mkdir -p /etc/ssh
-      echo -n ${escapeShellArg sshdConfig} > /etc/ssh/sshd_config
-
-      echo "export PATH=$PATH" >> /etc/profile
-      echo "export LD_LIBRARY_PATH=$LD_LIBRARY_PATH" >> /etc/profile
-
-      mkdir -p /root/.ssh
-      ${concatStrings (map (key: ''
-        echo ${escapeShellArg key} >> /root/.ssh/authorized_keys
-      '') cfg.authorizedKeys)}
-
-      ${flip concatMapStrings cfg.hostKeys (path: ''
-        # keys from Nix store are world-readable, which sshd doesn't like
-        chmod 0600 "${initrdKeyPath path}"
-      '')}
-
-      /bin/sshd -e
-    '';
-
-    boot.initrd.postMountCommands = mkIf (!config.boot.initrd.systemd.enable) ''
-      # Stop sshd cleanly before stage 2.
-      #
-      # If you want to keep it around to debug post-mount SSH issues,
-      # run `touch /.keep_sshd` (either from an SSH session or in
-      # another initrd hook like preDeviceCommands).
-      if ! [ -e /.keep_sshd ]; then
-        pkill -x sshd
-      fi
-    '';
-
     boot.initrd.secrets = listToAttrs
       (map (path: nameValuePair (initrdKeyPath path) path) cfg.hostKeys);
 
