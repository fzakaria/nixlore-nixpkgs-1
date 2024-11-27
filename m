From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/azure: add Gen 2 VM, aarch64 and accelerated networking support
Date: Wed, 27 Nov 2024 17:31:51 +0000
Message-ID: <333508.rc1861039453@nixpkgs.nixlore.dev>
In-Reply-To: <333508.rc1857498306@nixpkgs.nixlore.dev>
References: <333508@nixpkgs.nixlore.dev> <333508.rc1857498306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333508#discussion_r1861039453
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

I have published PR #359365 after testing via flake [codgician/azure-aarch64-nixos](https://github.com/codgician/azure-aarch64-nixos). Now grub2 console output should work for both Gen 1 and Gen 2 VM.
