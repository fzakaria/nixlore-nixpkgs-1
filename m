From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/systemd-stage-1: Enable LVM installer test
Date: Sun, 05 May 2024 10:08:53 +0000
Message-ID: <309236.patch.da635f35de3f@nixpkgs.nixlore.dev>
In-Reply-To: <309236@nixpkgs.nixlore.dev>
References: <309236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309236/commits/da635f35de3f9a471112a63f49fcb3c00e5bd334
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer-systemd-stage-1.nix | 2 +-
 nixos/tests/installer.nix                 | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/installer-systemd-stage-1.nix b/nixos/tests/installer-systemd-stage-1.nix
index 1dd55dada042..00205f941771 100644
--- a/nixos/tests/installer-systemd-stage-1.nix
+++ b/nixos/tests/installer-systemd-stage-1.nix
@@ -19,7 +19,7 @@
     luksroot
     luksroot-format1
     luksroot-format2
-    # lvm
+    lvm
     separateBoot
     separateBootFat
     separateBootZfs
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 7e835041eb39..fce2a11b5bf1 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -975,6 +975,9 @@ in {
           "mount LABEL=nixos /mnt",
       )
     '';
+    extraConfig = optionalString systemdStage1 ''
+      boot.initrd.services.lvm.enable = true;
+    '';
   };
 
   # Boot off an encrypted root partition with the default LUKS header format
