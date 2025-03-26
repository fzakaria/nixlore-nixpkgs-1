From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Wed, 26 Mar 2025 11:35:41 +0000
Message-ID: <393287.rc2013949044@nixpkgs.nixlore.dev>
In-Reply-To: <393287.patch.c0dcc49d242d@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.patch.c0dcc49d242d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2013949044
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -220,7 +291,15 @@ in
> [...]
>          '';
>        };
> +    };
>  
> +    efiBoot = {
> +      enable = mkOption {
> +        type = bool;
> +        default = true;

I don't know about this. How are you setting up the options for booting on BIOS systems? Do you have to explicitly disable this on BIOS systems?
