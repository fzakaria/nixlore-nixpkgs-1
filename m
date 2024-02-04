From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Sun, 04 Feb 2024 19:24:11 +0000
Message-ID: <284874.c1925888717@nixpkgs.nixlore.dev>
In-Reply-To: <284874@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#issuecomment-1925888717
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test would need to actually enable smm, but you're right it doesn't seem to hang anymore? I'm confused now. It was still blocking last week when I tried.

```
diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 3368a09b2344..ffced711aed9 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -537,7 +537,8 @@ let format' = format; in let
         ++ lib.optionals touchEFIVars [
           "-drive if=pflash,format=raw,unit=1,file=$efiVars"
         ] ++ lib.optionals (OVMF.systemManagementModeRequired or false) [
-          "-machine" "q35,smm=on"
+          "-machine" "q35,accel=kvm,smm=on"
+          "-global" "driver=cfi.pflash01,property=secure,value=on"
         ]
       );
       inherit memSize;
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 48b6075e8d74..deb147277658 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1167,7 +1167,8 @@ in
         "-device ${cfg.tpm.deviceModel},tpmdev=tpm_dev_0"
       ])
       (mkIf (cfg.efi.OVMF.systemManagementModeRequired or false) [
-        "-machine" "q35,smm=on"
+        "-machine" "q35,accel=kvm,smm=on"
+        "-global" "driver=cfi.pflash01,property=secure,value=on"
       ])
     ];

diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 6bfa9be3161b..5b4e7c9ec188 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -12,7 +12,7 @@ let
     virtualisation.useEFIBoot = true;
     boot.loader.systemd-boot.enable = true;
     boot.loader.efi.canTouchEfiVariables = true;
-    environment.systemPackages = [ pkgs.efibootmgr ];
+    environment.systemPackages = [ pkgs.efibootmgr pkgs.sbctl ];
   };
 in
 {
@@ -52,7 +52,7 @@ in
     };

     testScript = ''
-      machine.start()
+      machine.start(allow_reboot=True)
       machine.wait_for_unit("multi-user.target")

       machine.succeed("test -e /boot/loader/entries/nixos-generation-1.conf")
@@ -65,6 +65,19 @@ in

       # "bootctl install" should have created an EFI entry
       machine.succeed('efibootmgr | grep "Linux Boot Manager"')
+      print(machine.succeed('bootctl status'))
+      print(machine.succeed('sbctl status'))
+      machine.succeed('sbctl create-keys')
+      machine.succeed('sbctl enroll-keys --yes-this-might-brick-my-machine')
+      print(machine.succeed('find /boot -ls'))
+      print(machine.succeed('sbctl sign /boot/EFI/systemd/systemd-bootx64.efi'))
+      print(machine.succeed('sbctl sign /boot/EFI/BOOT/BOOTX64.EFI'))
+      print(machine.succeed('sbctl sign /boot/EFI/nixos/*bzImage.efi'))
+      print(machine.succeed('sbctl sign-all'))
+      print(machine.succeed('sbctl verify'))
+      print(machine.succeed('sbctl status'))
+      machine.reboot()
+      assert 'Secure Boot: enabled (user)' in machine.succeed('bootctl status')
     '';
   };
```
