From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/switch-to-configuration: add support for soft-reboot
Date: Tue, 07 May 2024 18:54:40 +0000
Message-ID: <309911.patch.550c25c5798e@nixpkgs.nixlore.dev>
In-Reply-To: <309911@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911/commits/550c25c5798ea54ee742b802dfd77f5dcd5ebcc8
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

switch-to-configuration boot will now create a symlink /run/next-system

systemctl soft-reboot will call /run/next-system/activate just before
soft-rebooting, making sure that the system we're rebooting into is activated.

Thus you can do:

nixos-rebuild boot && systemctl soft-reboot

now
---
 nixos/modules/system/activation/switch-to-configuration.pl | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index 4beca4f0a42a..2f7eb0840766 100755
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -115,6 +115,8 @@ if (($ENV{"NIXOS_NO_SYNC"} // "") ne "1") {
 }
 
 if ($action eq "boot") {
+    # /run/next-system/activate is called when systemctl soft-reboot is called
+    system("@coreutils@/bin/ln", "-sfn", "$toplevel", "/run/next-system") == 0 or exit 1;
     exit(0);
 }
 
