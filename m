From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Wed, 17 Jul 2024 12:15:58 +0000
Message-ID: <327444.rc1680949442@nixpkgs.nixlore.dev>
In-Reply-To: <327444.patch.4f6b37d15372@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev> <327444.patch.4f6b37d15372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#discussion_r1680949442
X-GitHub-Login: sheepforce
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

I think this would be a good use of `pythonRelaxDepsHook`, see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook
