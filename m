From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi4py: skip spawn related tests
Date: Tue, 26 Aug 2025 19:35:12 +0000
Message-ID: <422871.rc2301954085@nixpkgs.nixlore.dev>
In-Reply-To: <422871.rc2188236542@nixpkgs.nixlore.dev>
References: <422871@nixpkgs.nixlore.dev> <422871.rc2188236542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422871#discussion_r2301954085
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

I am not against using pytestCheckHook, but at least we should always ensure `python3Packages.mpi4py.override { mpi=mpich; }` build.
