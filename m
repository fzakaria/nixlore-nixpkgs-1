From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-manager: build from source, 1.5.2 -> 1.5.3
Date: Fri, 09 May 2025 17:38:23 +0000
Message-ID: <386857.rc2082175206@nixpkgs.nixlore.dev>
In-Reply-To: <386857@nixpkgs.nixlore.dev>
References: <386857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386857#discussion_r2082175206
X-GitHub-Login: TomaSajt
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

so, assuming that steam-run works fine on any linux distro, could we just do this?

```suggestion
+            winePath = `steam-run "${winePathResult}"`;
```
