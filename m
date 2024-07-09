From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.nose: fix, use pep517 builder
Date: Tue, 09 Jul 2024 21:19:15 +0000
Message-ID: <325935.rc1671252829@nixpkgs.nixlore.dev>
In-Reply-To: <325935.rc1671241260@nixpkgs.nixlore.dev>
References: <325935@nixpkgs.nixlore.dev> <325935.rc1671241260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325935#discussion_r1671252829
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nose/default.nix b/pkgs/development/python-modules/nose/default.nix
> @@ -14,14 +13,16 @@ buildPythonPackage rec {
> [...]
>    src = fetchPypi {
>      inherit pname version;
>      sha256 = "f1bffef9cbc82628f6e7d7b40d7e255aefaa1adb6a1b1d26c69a8b79e6208a98";
>    };
>  
> +  patches = [
> +    ./python-nose-py311.patch
> +    ./python-nose-py312.patch

Yes of course, good point.

Not sure if using `raw.githubusercontent.com` is the best way to pull a patch from Github, but it seems to work.
