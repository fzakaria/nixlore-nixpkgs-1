From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/azure: add Gen 2 VM, aarch64 and accelerated networking support
Date: Tue, 26 Nov 2024 17:53:16 +0000
Message-ID: <333508.rc1859006285@nixpkgs.nixlore.dev>
In-Reply-To: <333508.rc1857498306@nixpkgs.nixlore.dev>
References: <333508@nixpkgs.nixlore.dev> <333508.rc1857498306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333508#discussion_r1859006285
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
> @@ -1,67 +1,85 @@
> [...]
> -    ENV{DEVTYPE}=="disk", KERNEL!="sda" SUBSYSTEM=="block", SUBSYSTEMS=="scsi", KERNELS=="?:0:0:13", ATTR{removable}=="0", SYMLINK+="disk/by-lun/13"
> -    ENV{DEVTYPE}=="disk", KERNEL!="sda" SUBSYSTEM=="block", SUBSYSTEMS=="scsi", KERNELS=="?:0:0:14", ATTR{removable}=="0", SYMLINK+="disk/by-lun/14"
> -    ENV{DEVTYPE}=="disk", KERNEL!="sda" SUBSYSTEM=="block", SUBSYSTEMS=="scsi", KERNELS=="?:0:0:15", ATTR{removable}=="0", SYMLINK+="disk/by-lun/15"
> -
> -  '';
> -
> +  imports = [
> +    ../profiles/headless.nix

For 1, you are right and thanks for the nice catch. I might have overlooked when creating this PR.

For 2, I've been using `systemd-boot` in my test flake. I did not elaborate much on the grub + UEFI scenario so I kept the pre-existing defaults. Thanks for your report and I will try to fix that for v2 generation.

I will create a new PR to address them asap.
