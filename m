From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Wed, 26 Mar 2025 11:37:14 +0000
Message-ID: <393287.rc2013951193@nixpkgs.nixlore.dev>
In-Reply-To: <393287.patch.c0dcc49d242d@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.patch.c0dcc49d242d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2013951193
X-GitHub-Login: SigmaSquadron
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

```suggestion
        message = "Only one of 'virtualisation.xen.boot.efi.enable' or 'virtualisation.xen.boot.bios.enable' must be enabled.";
```
Shouldn't this be "***only one of 'virtualisation.xen.boot.efi.enable' or 'virtualisation.xen.boot.bios.enable' must be enabled*"? The assertion will allow for someone enabling *both* BIOS boot and EFI boot.
