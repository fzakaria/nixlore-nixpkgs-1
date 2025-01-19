From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: Split python module into separate derivation
Date: Sun, 19 Jan 2025 17:21:07 +0000
Message-ID: <370251.rc1921597903@nixpkgs.nixlore.dev>
In-Reply-To: <370251.rc1921596471@nixpkgs.nixlore.dev>
References: <370251@nixpkgs.nixlore.dev> <370251.rc1921596471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370251#discussion_r1921597903
X-GitHub-Login: tobim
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

Afair this was needed to fix the build, as fenics is broken on master.
```
=========================== short test summary info ============================
FAILED test/unit/misc/test_elements.py::Test_JIT::test_poisson - AttributeError: module 'numpy' has no attribute 'product'
```

This is not really related to the core change of this PR, so I can also drop it from this.
I simply fixed it because I wanted to make sure that all direct use-sites of boost in `python3Packages` work.
