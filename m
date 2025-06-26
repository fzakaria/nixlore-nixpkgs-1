From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutgen: 0.12.1 -> 1.0.0
Date: Thu, 26 Jun 2025 05:35:27 +0000
Message-ID: <420112.rc2168149341@nixpkgs.nixlore.dev>
In-Reply-To: <420112.patch.1cde5d5abbfa@nixpkgs.nixlore.dev>
References: <420112@nixpkgs.nixlore.dev> <420112.patch.1cde5d5abbfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420112#discussion_r2168149341
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lutgen/package.nix b/pkgs/by-name/lu/lutgen/package.nix
> @@ -8,20 +8,23 @@
> [...]
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-tOFO2eRWd03zzGX3Ia1IBQ27kmSMX7JgbXmaejRTfp4=";
> +  cargoHash = "sha256-VsKRLxh6uRG2A5AvJBMdD+bXg/X9mp5o1iPR9MZhrbQ=";
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> +  cargoBuildFlags = "--bin lutgen";
> +  cargoTestFlags = "-p lutgen-cli";

nitpick(non-blocking): Strings also seem to work, but most existing code uses lists.

```suggestion
  cargoBuildFlags = [
    "--bin"
    "lutgen"
  ];

  cargoTestFlags = [
    "-p"
    "lutgen-cli"
  ];
```
