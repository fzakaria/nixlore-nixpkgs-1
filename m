From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 15:04:00 +0000
Message-ID: <330917.rc1701974926@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1701845713@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1701845713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1701974926
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,312 @@
> [...]
> +
> +        structuredExtraConfig = config;
> +
> +        extraMeta = {
> +          branch = lib.versions.majorMinor version;
> +          maintainers = with lib.maintainers; [ drakon64 ];
> +          description = variantDescription;
> +          broken = stdenv.isAarch64;

> setting `broken` is fine for now.

No, there is a BIG difference here: Zen supports Aarch64, it is "broken in Nixpkgs" -- while CachyOS themselves does not support Aarch64.

In theory, by removing it from "platforms" should also remove it from documentation/search for that platform. But I guess that's not being used by search.nixos.org or `legacyPackages`.
