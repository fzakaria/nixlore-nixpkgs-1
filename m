From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: fix systemd-boot security warnings
Date: Mon, 08 Apr 2024 19:01:00 +0000
Message-ID: <300673.rc1556329174@nixpkgs.nixlore.dev>
In-Reply-To: <300673.patch.8ee9b79cc41e@nixpkgs.nixlore.dev>
References: <300673@nixpkgs.nixlore.dev> <300673.patch.8ee9b79cc41e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300673#discussion_r1556329174
X-GitHub-Login: Aleksanaa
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

This condition is somewhat strange. Maybe we need to make it more precise or more general?
