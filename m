From: "tamara-schmitz" <tamara-schmitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zramSwap: by default disable zSwap and set sysctls
Date: Tue, 29 Oct 2024 11:47:05 +0000
Message-ID: <351002.rc1820643948@nixpkgs.nixlore.dev>
In-Reply-To: <351002.rc1820439505@nixpkgs.nixlore.dev>
References: <351002@nixpkgs.nixlore.dev> <351002.rc1820439505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351002#discussion_r1820643948
X-GitHub-Login: tamara-schmitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zram.nix b/nixos/modules/config/zram.nix
> @@ -92,6 +92,46 @@ in
> [...]
> +        '';
> +      };
> +
> +      disable-zswap = lib.mkOption {
> +        default = true;
> +        type = lib.types.bool;
> +        description = ''
> +          When using zram-backed swap, it is unwise to have zswap enabled.

No. Because this is something you should combine. If you want to have a physically backed swap here are two ways you can do this:
- configure a backing device for the zram (there is a config for that in zramSwap). So zram decides if pages are incompressible and should be stored to disk.
- or much better: don't use zramSwap at all! have a swapfile or swap partition and have zswap turned on (this is what zswap was made for, that is its intended purpose and this is the ideal setup)

Combining zramswap and physical swap is not a great idea. Data that is really at the far end of the LRU (least recently used list) gets put into zramswap first because zramswap is mounted with a higher priority. And then if pressure gets higher, the items further up in the LRU list are swapped onto disk. So you have very likely never touched pages in zramswap while the more frequently used pages are paged to disk. Not ideal.
