From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/brightbox-image: prefer 'umask' over 'chmod'
Date: Sun, 28 Apr 2024 13:06:29 +0000
Message-ID: <307461.patch.6ce998e47e80@nixpkgs.nixlore.dev>
In-Reply-To: <307461@nixpkgs.nixlore.dev>
References: <307461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307461/commits/6ce998e47e806dae10d94052a001b3831e9aeb24
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/virtualisation/brightbox-image.nix  | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/virtualisation/brightbox-image.nix b/nixos/modules/virtualisation/brightbox-image.nix
index 15f8fd6d8f7d..f16323f7daac 100644
--- a/nixos/modules/virtualisation/brightbox-image.nix
+++ b/nixos/modules/virtualisation/brightbox-image.nix
@@ -10,7 +10,8 @@ in
   system.build.brightboxImage =
     pkgs.vmTools.runInLinuxVM (
       pkgs.runCommand "brightbox-image"
-        { preVM =
+        {
+          preVM =
             ''
               mkdir $out
               diskImage=$out/$diskImageBase
@@ -112,7 +113,8 @@ in
   environment.systemPackages = [ pkgs.cryptsetup ];
 
   systemd.services.fetch-ec2-data =
-    { description = "Fetch EC2 Data";
+    {
+      description = "Fetch EC2 Data";
 
       wantedBy = [ "multi-user.target" "sshd.service" ];
       before = [ "sshd.service" ];
@@ -141,7 +143,6 @@ in
                       cat /root/key.pub >> /root/.ssh/authorized_keys
                       echo "new key added to authorized_keys"
                   fi
-                  chmod 600 /root/.ssh/authorized_keys
                   rm -f /root/key.pub
               fi
           fi
@@ -154,13 +155,15 @@ in
           key_pub="$(sed 's/SSH_HOST_DSA_KEY_PUB://; t; d' /root/user-data)"
           if [ -n "$key" -a -n "$key_pub" -a ! -e /etc/ssh/ssh_host_dsa_key ]; then
               mkdir -m 0755 -p /etc/ssh
-              (umask 077; echo "$key" > /etc/ssh/ssh_host_dsa_key)
+              echo "$key" > /etc/ssh/ssh_host_dsa_key
               echo "$key_pub" > /etc/ssh/ssh_host_dsa_key.pub
           fi
         '';
 
-      serviceConfig.Type = "oneshot";
-      serviceConfig.RemainAfterExit = true;
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        UMask = "0077";
+      };
     };
-
 }
