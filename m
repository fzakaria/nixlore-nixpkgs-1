From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-manager: build from source, 1.5.2 -> 1.5.3
Date: Sat, 10 May 2025 00:08:17 +0000
Message-ID: <386857.rc2082673243@nixpkgs.nixlore.dev>
In-Reply-To: <386857.rc2082175206@nixpkgs.nixlore.dev>
References: <386857@nixpkgs.nixlore.dev> <386857.rc2082175206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386857#discussion_r2082673243
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bs-manager/use-proton-wine-on-nixos.patch b/pkgs/by-name/bs/bs-manager/use-proton-wine-on-nixos.patch
> @@ -0,0 +1,40 @@
> [...]
> +                 log.error(winePathError);
> +                 return false;
> +             }
> +-            winePath = `"${winePathResult}"`;
> ++
> ++            winePath = await this.linuxService.isNixOS()
> ++                ? `steam-run "${winePathResult}"`
> ++                : `"${winePathResult}"`;

> Oh, I see...
> 
> Okay I think we should decide between these two options:
> 
>     1. completely remove the mention of NixOS from upstream and just do the `steam-run` thing as a nixpkgs patch (perhaps unconditionally).
>        Pro: Upstream has less platforms to worry about.
>        (Con): If we make it unconditional, non-NixOS consumers will use `steam-run` which is not necessarry
> 
>     2. We make upstream handle it.
>        Pro: NixOS users can develop the package from the repo itself (though they could just change that line locally instead)
>        Pro: First party support
>        Con: Upstream has to handle NixOS's weirdness, without the core maintainer actually being a user of NixOS

@Mistyttm would you like to weigh in on this?
