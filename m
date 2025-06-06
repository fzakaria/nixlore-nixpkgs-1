From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Fri, 06 Jun 2025 19:07:31 +0000
Message-ID: <308395.rc2132757660@nixpkgs.nixlore.dev>
In-Reply-To: <308395.patch.7b5cc0fc8292@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev> <308395.patch.7b5cc0fc8292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#discussion_r2132757660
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

```suggestion
     passthru = {
       binaries = binaries;
       bin = simutrans-bin;
       pakSpec = pakSpec;
       meta = simutrans-bin.meta // {
         hydraPlatforms = [ ];
       };
     };
```
I am a bit confused by having bin and binaries here. They seem duplicated. Also placing meta in passthru is a bit unusual. I would expect it on the same level as passthru
