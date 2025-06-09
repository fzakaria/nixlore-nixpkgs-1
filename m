From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Mon, 09 Jun 2025 16:32:48 +0000
Message-ID: <308395.rc2136046756@nixpkgs.nixlore.dev>
In-Reply-To: <308395.rc2132757660@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev> <308395.rc2132757660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#discussion_r2136046756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
> @@ -2,196 +2,439 @@
> [...]
> -      passthru.meta = binaries.meta // {
> +      strip = false;
> +      passthru.meta = simutrans-bin.meta // {
>          hydraPlatforms = [ ];
>        };
> -      passthru.binaries = binaries;
> +      passthru.bin = simutrans-bin;
> +      passthru.pakSpec = pakSpec;

I think the -bin suffix is for real packages and as far as I have understood it, simutrans-binaries is not a real packages but just a collection of binary files for simutrans.
