From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-mpl: fix darwin
Date: Wed, 23 Oct 2024 20:45:51 +0000
Message-ID: <350784.rc1813533335@nixpkgs.nixlore.dev>
In-Reply-To: <350784.rc1813485623@nixpkgs.nixlore.dev>
References: <350784@nixpkgs.nixlore.dev> <350784.rc1813485623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350784#discussion_r1813533335
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-mpl/default.nix b/pkgs/development/python-modules/pytest-mpl/default.nix
> @@ -43,10 +43,13 @@ buildPythonPackage rec {
> [...]
>  
> +  # need to set MPLBACKEND=agg for headless matplotlib for darwin
> +  # https://github.com/matplotlib/matplotlib/issues/26292
>    # The default tolerance is too strict in our build environment
>    # https://github.com/matplotlib/pytest-mpl/pull/9
>    # https://github.com/matplotlib/pytest-mpl/issues/225
>    preCheck = ''
> +    export MPLBACKEND=agg

setupHook could do weird things in dev shells -- as noted in matrix by Emily
