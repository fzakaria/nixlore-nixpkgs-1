From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 19:37:58 +0000
Message-ID: <380691.rc2258098753@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc2258060238@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc2258060238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258098753
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix b/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix
> @@ -52,17 +52,19 @@ buildPythonPackage rec {
> [...]
> -    nix-prefetch-git
> -    nurl
>    ];
>  
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +

Agreed, unless you can get away with a more specific fix, e.g. `export XDG_CACHE_HOME=$(mktemp -d)`
