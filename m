From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Mon, 03 Mar 2025 18:15:42 +0000
Message-ID: <386368.rc1977966224@nixpkgs.nixlore.dev>
In-Reply-To: <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1977966224
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -0,0 +1,210 @@
> [...]
> +      type = types.bool;
> +      description = ''
> +        Whether or not to install the limine EFI files.
> +      '';
> +    };
> +
> +    installBios = mkOption {
> +      default = pkgs.stdenv.hostPlatform.isi686;

BIOS on x86_64 and UEFI on i686 both exist, I think this should be `!installEfi && isx86` or similar. Only as a default tho, we shouldn't prevent BIOS/UEFI hybrid installations.
