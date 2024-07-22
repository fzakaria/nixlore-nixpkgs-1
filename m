From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Mon, 22 Jul 2024 09:29:25 +0000
Message-ID: <327444.rc1686257298@nixpkgs.nixlore.dev>
In-Reply-To: <327444.patch.4f6b37d15372@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev> <327444.patch.4f6b37d15372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#discussion_r1686257298
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
> @@ -74,20 +78,27 @@ buildPythonPackage rec {
> [...]
> +    pytest-mpi
>      openssh
>    ];
> +  # https://github.com/NixOS/nixpkgs/issues/255262
> +  preCheck = ''
> +    cd $out
> +  '';
> +  # From some reason these fail when mpi support is enabled, due to concurrent

```suggestion
  # For some reason these fail when mpi support is enabled, due to concurrent
```
