From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: Split python module into separate derivation
Date: Sun, 19 Jan 2025 17:12:49 +0000
Message-ID: <370251.rc1921596471@nixpkgs.nixlore.dev>
In-Reply-To: <370251@nixpkgs.nixlore.dev>
References: <370251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370251#discussion_r1921596471
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fenics/default.nix b/pkgs/development/python-modules/fenics/default.nix
> @@ -4,15 +4,15 @@
> [...]
>    doxygen,
>    eigen,
>    hdf5,
>    lapack,
>    mpi,
>    mpi4py,
> -  numpy,
> +  numpy_1,

AIUI this isn’t allowed because Python package overrides have to be global (since versions of the same package can’t mix within one Python environment).
