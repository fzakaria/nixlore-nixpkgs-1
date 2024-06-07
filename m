From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Fri, 07 Jun 2024 04:08:36 +0000
Message-ID: <317772.rc1630622478@nixpkgs.nixlore.dev>
In-Reply-To: <317772.rc1630468833@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.rc1630468833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1630622478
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

> With the hardcoded value (and removing --all-systems), it tries calling a binfmt I have set up for x86

Ah that's great to know, that's what I'm trying to get at. So the hardcoded value _does_ end up causing problem on Darwin. If it wouldn't have caused problems, removing it would be barking up the wrong tree.

I think removing the hardcoded value and the `optionalAttrs` is a separate enough change that it deserves its own commit, with the commit message saying that it fixes building tests on non-x86_64-linux systems. Arguably this is a change that makes the result _less_ pure even!
