From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Sun, 02 Mar 2025 21:23:30 +0000
Message-ID: <386368.rc1976721041@nixpkgs.nixlore.dev>
In-Reply-To: <386368.rc1976658896@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.rc1976658896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1976721041
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -0,0 +1,155 @@
> [...]
> +        Whether to allow editing the boot entries before booting them.
> +        It is recommended to set this to false, as it allows gaining root
> +        access by passing `init=/bin/sh` as a kernel parameter.
> +      '';
> +    };
> +
> +    maxGenerations = mkOption {
> +      default = 10;

A complicating factor is that systemd-boot and grub support ext4, meaning they can mount the Nix store partition on most systems and avoid copying kernels and initrds. Limine by-design only supports FAT and ISO9660, meaning a dedicated boot partition is required even with BIOS boot (unless you somehow managed to put your nix store on a FAT32 partition).

When copying kernels, it can make disk usage inconsistent, since it can vary drastically depending on how much the generations share kernels and initrds. Adding in alternate profiles and specialisations makes it even more complex, since they can range between not increasing the usage at all, to doubling the usage depending on whether or not the differences affect the kernel or initrd.
