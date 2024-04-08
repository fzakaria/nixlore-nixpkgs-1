From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: fix systemd-boot security warnings
Date: Mon, 08 Apr 2024 19:57:35 +0000
Message-ID: <300673.rc1556371804@nixpkgs.nixlore.dev>
In-Reply-To: <300673.rc1556329174@nixpkgs.nixlore.dev>
References: <300673@nixpkgs.nixlore.dev> <300673.rc1556329174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300673#discussion_r1556371804
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -453,6 +453,17 @@ sub in {
>          }
>      }
>  
> +    # Preserve umask (fmask, dmask) settings for vfat filesystems.
> +    # (The default is to mount these world-readable, but that's a security risk
> +    # for the EFI System Partition.)
> +    if ($fsType eq "vfat") {

Ah, I see. I thought about checking the mountpoint, but then again I didn't want to introduce weird/artificial restrictions in this tool either.

Having nixos-generate-config emit fmask= and dmask= on non-ESP mounts isn't necessarily a bad thing either. One could argue it's the correct thing to do in any case (preserving the permissions that was used at install time). The only thing I could think of was if we could detect when no umask was used for the mount and then _not_ emit fmask= and dmask= in hardware-configuration.nix. But I'm not sure where the default mount option should be read from, and so I don't think it's worth doing.

> Also do partitions in other formats need this feature?

I don't know. But this was specifically a fix for systemd-boot/EFI, and it only supports FAT32. (Also, we can always improve later.)
