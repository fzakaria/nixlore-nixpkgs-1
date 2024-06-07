From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Fri, 07 Jun 2024 01:58:44 +0000
Message-ID: <317772.rc1630525858@nixpkgs.nixlore.dev>
In-Reply-To: <317772.rc1630468833@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.rc1630468833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1630525858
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

It looks very sensible, but I think I'm still not understanding a piece of the puzzle: Why was this hardcoded before without ever causing problems? I can't test it locally right now, but I presume `nix flake check` on e.g. Darwin fails if this is left hardcoded? Did nobody on Darwin ever evaluate `release-lib.nix`, or is the `pkgs` it imports never really used perhaps? Perhaps it's hardcoded for a reason, such that you get reproducible results on all systems? Looking at the git blame might be useful

Would be great to figure this out, especially because nobody seems to really know the code here well!
