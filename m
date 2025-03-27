From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 09:19:34 +0000
Message-ID: <393287.rc2016038063@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2013951193@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2013951193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2016038063
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -610,10 +709,12 @@ in
> [...]
>        }
>        {
> -        assertion =
> -          config.boot.loader.systemd-boot.enable
> -          || (config.boot ? lanzaboote) && config.boot.lanzaboote.enable;
> -        message = "Xen only supports booting on systemd-boot or Lanzaboote.";
> +        assertion = cfg.efiBoot.enable || cfg.biosBoot.enable;
> +        message = "Either efiBoot.enable or biosBoot.enable must be enabled";

That was initially an intended configuration option yes, to cater to bootloaders capable for booting both, for users who might be migrating from bios to EFI booting or CSM to pure EFI booting. I didn't end up taking the route where this was managed by this module, and install relegated this to the bootloader module by using a pure bootspec extension approach in this PR. So this has been deleted, I've pushed a commit.
