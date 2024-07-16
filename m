From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Tue, 16 Jul 2024 11:52:32 +0000
Message-ID: <327444.rc1679256635@nixpkgs.nixlore.dev>
In-Reply-To: <327444.rc1678997088@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev> <327444.rc1678997088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#discussion_r1679256635
X-GitHub-Login: sheepforce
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

Yes, doesn't work without MPI. Using mpiexec is necessary to start the multiple processes and make them find each other in an MPI communicator. mpi4py may try to do it itself but usually this is a quite insane approach. So the presence of mpiexec doesn't have to say too much there. Still, mpi4py is required for the MPI API in Python.
