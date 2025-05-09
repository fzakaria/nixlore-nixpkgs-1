From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-manager: build from source, 1.5.2 -> 1.5.3
Date: Fri, 09 May 2025 17:40:53 +0000
Message-ID: <386857.rc2082186983@nixpkgs.nixlore.dev>
In-Reply-To: <386857.rc2082175206@nixpkgs.nixlore.dev>
References: <386857@nixpkgs.nixlore.dev> <386857.rc2082175206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386857#discussion_r2082186983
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

I think so - I just had the NixOS check to be consistent with other parts in bs-manager, and so I could submit it upstream (https://github.com/Zagrios/bs-manager/pull/870)
