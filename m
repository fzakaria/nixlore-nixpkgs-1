From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/plymouth: plymouth-switch-root-initramfs run on stage2 systemd
Date: Mon, 31 Mar 2025 20:41:24 +0000
Message-ID: <395008.patch.513b1b1107e7@nixpkgs.nixlore.dev>
In-Reply-To: <395008@nixpkgs.nixlore.dev>
References: <395008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395008/commits/513b1b1107e7053b7e6410fdd61c477adba885b8
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/plymouth.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 53df5c214146..271e11e448ba 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -167,6 +167,16 @@ in
     systemd.services.plymouth-poweroff.wantedBy = [ "poweroff.target" ];
     systemd.services.plymouth-reboot.wantedBy = [ "reboot.target" ];
     systemd.services.plymouth-read-write.wantedBy = [ "sysinit.target" ];
+    systemd.services.plymouth-switch-root-initramfs.wantedBy = [
+      "halt.target"
+      "kexec.target"
+      "poweroff.target"
+      "reboot.target"
+      "plymouth-switch-root-initramfs.service"
+    ];
+    systemd.services.plymouth-switch-root-initramfs.after = [
+      "generate-shutdown-ramfs.service"
+    ];
     systemd.services.systemd-ask-password-plymouth.wantedBy = [ "multi-user.target" ];
     systemd.paths.systemd-ask-password-plymouth.wantedBy = [ "multi-user.target" ];
 
@@ -256,13 +266,6 @@ in
           "initrd-switch-root.target"
           "sysinit.target"
         ];
-        plymouth-switch-root-initramfs.wantedBy = [
-          "halt.target"
-          "kexec.target"
-          "plymouth-switch-root-initramfs.service"
-          "poweroff.target"
-          "reboot.target"
-        ];
         plymouth-switch-root.wantedBy = [ "initrd-switch-root.target" ];
       };
       # Link in runtime files before starting
