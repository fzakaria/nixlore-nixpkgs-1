From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 09:18:09 +0000
Message-ID: <393287.rc2016035576@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2013940946@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2013940946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2016035576
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -51,21 +57,25 @@ let
> [...]
>      };
>  
>      # We disable SC2016 because we don't want to expand the regexes in the sed commands.
>      excludeShellChecks = [ "SC2016" ];
>  
>      text = readFile ./xen-boot-builder.sh;
> +
> +    efiMountPoint = config.boot.loader.efi.efiSysMountPoint;

Not sure how this crept in. Removed.
