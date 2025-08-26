From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi4py: skip spawn related tests
Date: Tue, 26 Aug 2025 19:31:44 +0000
Message-ID: <422871.rc2301945641@nixpkgs.nixlore.dev>
In-Reply-To: <422871.rc2188236542@nixpkgs.nixlore.dev>
References: <422871@nixpkgs.nixlore.dev> <422871.rc2188236542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422871#discussion_r2301945641
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -40,20 +41,27 @@ buildPythonPackage rec {
> [...]
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    for nproc in {1..2}; do
> +      echo "Testing mpi4py (np=$nproc)"
> +      mpiexec -n $nproc python test/main.py -v
> +      echo "Testing mpi4py.futures (np=$nproc)"
> +      mpiexec -n $nproc python demo/futures/test_futures.py -v

See mpi4py official CI: https://github.com/mpi4py/mpi4py/blob/db1a683a294c000d6de7d81c340336f6e43f235a/.github/workflows/ci-test.yml#L92-L96
And archlinux PKGBUILD:
https://gitlab.archlinux.org/archlinux/packaging/packages/python-mpi4py/-/blob/main/PKGBUILD?ref_type=heads#L46-L47

We can not cover the test $nproc > 2 with pytestCheckHook, hence respecting how official mpi4py doing their tests.
