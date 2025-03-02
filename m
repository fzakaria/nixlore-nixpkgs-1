From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Sun, 02 Mar 2025 15:52:39 +0000
Message-ID: <386368.rc1976658896@nixpkgs.nixlore.dev>
In-Reply-To: <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1976658896
X-GitHub-Login: lzcunt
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

IIRC systemd-boot (and probably grub too) does not limit this by default (I suggest verifying that, but I have 200+ entries in mine). Boot partition disk space is probably more than enough for potentially thousands of entries, this is simply just a plain text config file. 10 is nowhere near enough for a default value here.
