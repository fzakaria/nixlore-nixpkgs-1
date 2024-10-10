From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plotly: cleanup, enable checks on darwin
Date: Thu, 10 Oct 2024 20:08:47 +0000
Message-ID: <347763.rc1796037639@nixpkgs.nixlore.dev>
In-Reply-To: <347763.rc1795735585@nixpkgs.nixlore.dev>
References: <347763@nixpkgs.nixlore.dev> <347763.rc1795735585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347763#discussion_r1796037639
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
> @@ -66,7 +65,7 @@ buildPythonPackage rec {
>      ipython
>      ipywidgets
>      which
> -    orca
> +    # orca # unable to locate binary, is this the right package?

nice finding that orca is legacy! 

`optional-dependencies` is supposed to mirror the optional deps [defined in the package manifest](https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#dependencies-and-requirements), which I can't see plotly doing that neither in the code nor in the produced METADATA file.

kaleido is already in `dependencies` and thus need not also be added to check inputs
