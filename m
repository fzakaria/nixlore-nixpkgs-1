From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-1: no longer able to mount multi-device btrfs
Date: Sun, 05 Nov 2023 15:42:52 +0000
Message-ID: <265668.c1793772135@nixpkgs.nixlore.dev>
In-Reply-To: <265668@nixpkgs.nixlore.dev>
References: <265668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265668#issuecomment-1793772135
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using 

```patch
diff --git a/nixos/tests/systemd-initrd-btrfs-raid.nix b/nixos/tests/systemd-initrd-btrfs-raid.nix
index 9196033789cb..89ef7176b0d0 100644
--- a/nixos/tests/systemd-initrd-btrfs-raid.nix
+++ b/nixos/tests/systemd-initrd-btrfs-raid.nix
@@ -14,10 +14,10 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
     boot.loader.efi.canTouchEfiVariables = true;
 
     environment.systemPackages = with pkgs; [ btrfs-progs ];
-    boot.initrd.systemd = {
-      enable = true;
-      emergencyAccess = true;
-    };
+    # boot.initrd.systemd = {
+    #   enable = true;
+    #   emergencyAccess = true;
+    # };
 
     specialisation.boot-btrfs-raid.configuration = {
       fileSystems = lib.mkVMOverride {
@@ -39,7 +39,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
     machine.wait_for_unit("multi-user.target")
 
     # Ensure we have successfully booted from the RAID
-    assert "(initrd)" in machine.succeed("systemd-analyze")  # booted with systemd in stage 1
+    # assert "(initrd)" in machine.succeed("systemd-analyze")  # booted with systemd in stage 1
     assert "/dev/vdb on / type btrfs" in machine.succeed("mount")
     assert "hello" in machine.succeed("cat /test")
     assert "Total devices 2" in machine.succeed("btrfs filesystem show")
```

bisect revealed f126ff2c29d747d6e013690f27baa3ae0814349f as the cause. cc @trofi
