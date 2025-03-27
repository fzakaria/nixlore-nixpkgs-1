From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 09:16:13 +0000
Message-ID: <393287.rc2016032083@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2013949044@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2013949044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2016032083
X-GitHub-Login: digitalrane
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

Nice catch, this was cruft from an initial implementation I'd forgotten to remove.

So, this is only really to cater to bootloaders which support both BIOS & Limine booting for Xen. Namely, Limine. I suspect if we wanted to support GRUB we'd have a similar issue. My initial implementation was going to try and handle this by extending the boot builder script, and this is left-over from this. I've pushed a commit to remove it, and the asserts which were validating this config. It's not needed.
