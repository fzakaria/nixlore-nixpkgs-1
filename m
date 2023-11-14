From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.xdg: fetch from PyPI instead of GitHub
Date: Tue, 14 Nov 2023 15:48:23 +0000
Message-ID: <267436.rc1392816550@nixpkgs.nixlore.dev>
In-Reply-To: <267436.rc1392771432@nixpkgs.nixlore.dev>
References: <267436@nixpkgs.nixlore.dev> <267436.rc1392771432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267436#discussion_r1392816550
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdg/default.nix b/pkgs/development/python-modules/xdg/default.nix
> @@ -1,20 +1,23 @@
> [...]
>    format = "pyproject";
>  
> -  src = fetchFromGitHub {
> -    owner = "srstevenson";
> -    repo = pname;
> -    rev = "refs/tags/${version}";
> -    hash = "sha256-yVuruSKv99IZGNCpY9cKwAe6gJNAWjL+Lol2D1/0hiI=";
> +  # the github source uses `xdg_base_dirs`, but pypi's sdist maintains `xdg` for compatibility.

> We might have to fetch from this branch: https://github.com/srstevenson/xdg-base-dirs/tree/srstevenson/deprecate-xdg

I have no problem accepting this commit, but I don't think it is better to use fetchFromGitHub than fetchPypi in this case.
