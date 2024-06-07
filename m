From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Fri, 07 Jun 2024 00:58:34 +0000
Message-ID: <317772.rc1630468833@nixpkgs.nixlore.dev>
In-Reply-To: <317772.patch.d2adfad3bdb6@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.patch.d2adfad3bdb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1630468833
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
> @@ -33,7 +34,7 @@ let
>      systems
>      ;
>  
> -  pkgs = packageSet (recursiveUpdate { system = "x86_64-linux"; config.allowUnsupportedSystem = true; } nixpkgsArgs);
> +  pkgs = packageSet (recursiveUpdate { inherit system; config.allowUnsupportedSystem = true; } nixpkgsArgs);

This and the other change in this file doesn't seem to be making it purer, but rather makes the system not hardcoded. I guess it wasn't possible to run this on non-x86_64-linux systems before?
