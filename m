From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.xdg: fetch from PyPI instead of GitHub
Date: Tue, 14 Nov 2023 21:35:02 +0000
Message-ID: <267436.rc1393325817@nixpkgs.nixlore.dev>
In-Reply-To: <267436.patch.7565e18097c7@nixpkgs.nixlore.dev>
References: <267436@nixpkgs.nixlore.dev> <267436.patch.7565e18097c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267436#discussion_r1393325817
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdg/default.nix b/pkgs/development/python-modules/xdg/default.nix
> @@ -1,20 +1,23 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "srstevenson";
> -    repo = pname;
> -    rev = "refs/tags/${version}";
> -    hash = "sha256-yVuruSKv99IZGNCpY9cKwAe6gJNAWjL+Lol2D1/0hiI=";
> +  # the github source uses `xdg_base_dirs`, but pypi's sdist maintains `xdg` for compatibility.
> +  # there are actually breaking changes in xdg_base_dirs,
> +  # and libraries that want to support python 3.10 and below need to use xdg.

Nitpick, but I think you mean Python 3.9 and below. `xdg-base-dirs` claims to work with Python 3.10.
