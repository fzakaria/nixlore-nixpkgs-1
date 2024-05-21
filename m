From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.sfepy: 2023.1 -> 2024.1
Date: Tue, 21 May 2024 08:58:42 +0000
Message-ID: <313314.rc1607923981@nixpkgs.nixlore.dev>
In-Reply-To: <313314.patch.8615e6e9973a@nixpkgs.nixlore.dev>
References: <313314@nixpkgs.nixlore.dev> <313314.patch.8615e6e9973a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313314#discussion_r1607923981
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sfepy/default.nix b/pkgs/development/python-modules/sfepy/default.nix
> @@ -15,23 +21,34 @@
> [...]
> +    oldest-supported-numpy
> +    setuptools
> +    scikit-build
> +  ];
> +
> +  dontUseCmakeConfigure = true;
> +
> +  dependencies = [

Let's clean up the dependencies.

`cython_0` should go to `build-system`, and `mpi4py`, `psutil`, and `openssh` should be removed.
https://github.com/sfepy/sfepy/blob/be30a1f400c07a756795eef1607bdd353e524a28/setup.py#L199-L209
