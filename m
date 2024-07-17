From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Wed, 17 Jul 2024 14:59:13 +0000
Message-ID: <327444.rc1681213857@nixpkgs.nixlore.dev>
In-Reply-To: <327444.rc1680949442@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev> <327444.rc1680949442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#discussion_r1681213857
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
> @@ -39,10 +39,12 @@ buildPythonPackage rec {
>      ./mpi4py-requirement.patch
>    ];
>  
> -  # avoid strict pinning of numpy
> +  # avoid strict pinning of numpy and mpi4py
>    postPatch = ''

> I think this would be a good use of `pythonRelaxDepsHook`, see [`master`/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md?rgh-link-date=2024-07-17T12%3A15%3A58Z#using-pythonrelaxdepshook-using-pythonrelaxdepshook)

The peculiar thing about `pythonRelaxDepsHook` is that it doesn't work for dependencies defined in `pyproject.toml`, so for the numpy constraint it won't help. This has always bothered me so I opened https://github.com/NixOS/nixpkgs/issues/327941 and linked to it in the numpy comment.
