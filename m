From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpi4py: skip spawn related tests
Date: Sun, 06 Jul 2025 12:36:14 +0000
Message-ID: <422871.rc2188236542@nixpkgs.nixlore.dev>
In-Reply-To: <422871.patch.b80fccf9acd5@nixpkgs.nixlore.dev>
References: <422871@nixpkgs.nixlore.dev> <422871.patch.b80fccf9acd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422871#discussion_r2188236542
X-GitHub-Login: doronbehar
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

What surprises me mostly is the fact that only very specific test files are iterated. Do you have an explanation for that? I also failed to find a solid evidence that upstream does the same.
