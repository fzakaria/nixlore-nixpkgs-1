From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: Specify mpi executable path as build flag
Date: Sun, 15 Dec 2024 16:29:55 +0000
Message-ID: <358754.rc1885757801@nixpkgs.nixlore.dev>
In-Reply-To: <358754.patch.04ca16651fee@nixpkgs.nixlore.dev>
References: <358754@nixpkgs.nixlore.dev> <358754.patch.04ca16651fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358754#discussion_r1885757801
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
> @@ -62,6 +62,7 @@ stdenv.mkDerivation rec {
>      "--CC=mpicc"
>      "--with-cxx=mpicxx"
>      "--with-fc=mpif90"
> +    "--with-mpiexec=${mpi}/bin/mpiexec"

This will not work with cross as just ${mpi} refers to `pkgsHostTarget` version

Try this

```suggestion
    "--with-mpiexec=mpiexec"
```

If that doesn't work then `buildPackages.mpi`
