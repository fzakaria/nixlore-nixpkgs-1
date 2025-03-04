From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Tue, 04 Mar 2025 20:09:58 +0000
Message-ID: <386368.rc1980160702@nixpkgs.nixlore.dev>
In-Reply-To: <386368.rc1980117916@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.rc1980117916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1980160702
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -0,0 +1,217 @@
> [...]
> +      }
> +      {
> +        assertion = cfg.efiSupport || cfg.biosSupport;
> +        message = "Both UEFI support and BIOS support for Limine are disabled, this will result in an unbootable system";
> +      }
> +    ];
> +
> +    boot.loader.grub.enable = mkDefault false;

This is also done by the `systemd-boot` module, because `boot.loader.grub.enable` defaults to true on non-container systems. An assert is not needed because of the `system.boot.loader.id` option (which can only be set once) right after this line.
