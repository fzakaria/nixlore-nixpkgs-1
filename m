From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Sun, 28 Dec 2025 13:10:29 +0000
Message-ID: <308395.rc2649694351@nixpkgs.nixlore.dev>
In-Reply-To: <308395.patch.46e31765d3ae@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev> <308395.patch.46e31765d3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#discussion_r2649694351
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15219,12 +15245,16 @@ with pkgs;
>    tower-pixel-dungeon = callPackage ../games/shattered-pixel-dungeon/tower-pixel-dungeon { };
>  
>    # get binaries without data built by Hydra
> -  simutrans_binaries = lowPrio simutrans.binaries;
> +  simutrans-bin = lowPrio simutrans.bin;

I would say, `-bin` is usually reserved for packages that pull in foreign binaries and wrap/patch them.

I think this should just be called `simutrans-unwrapped`, which also means that it could be split into two derivations (one packaging just the engine, another wrapping it with the paks).

e.g.

`pkgs/by-name/si/simutrans-unwrapped/package.nix`
```
<what is currently simutrans-bin>
```
`pkgs/by-name/si/simutrans/package.nix`
```
{
  simutrans-unwrapped,
  ...
}:

withPaks ...
```
