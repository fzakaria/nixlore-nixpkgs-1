From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Tue, 16 Jul 2024 15:19:11 +0000
Message-ID: <327444.rc1679610942@nixpkgs.nixlore.dev>
In-Reply-To: <327444.rc1678997088@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev> <327444.rc1678997088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#discussion_r1679610942
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
> @@ -24,10 +24,9 @@
>    numpy,
>    scipy,
>    matplotlib,
> -  h5py-mpi,
> +  h5py,
>    cython,
>    autograd,
> -  mpi4py,

> Yes, doesn't work without MPI. Using mpiexec is necessary to start the multiple processes and make them find each other in an MPI communicator. mpi4py may try to do it itself but usually this is a quite insane approach. So the presence of mpiexec doesn't have to say too much there. Still, mpi4py is required for the MPI API in Python.

OK it came out good you insisted. Inspecting further the state of things upstream led me to realize mpi4py is not exactly broken, the issue was that I didn't add `mpi` to the `nativeBuildInputs`, and using the latest revision also helped.

I also managed to successfully use it to package a new `pytest-mpi`, and add tests to `h5py` (the later was the original motivation for this PR).
