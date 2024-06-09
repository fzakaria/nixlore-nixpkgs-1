From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.torchWithRocm: mark as broken
Date: Sun, 09 Jun 2024 11:13:14 +0000
Message-ID: <318338.rc1632237709@nixpkgs.nixlore.dev>
In-Reply-To: <318338.patch.ac2f1527c612@nixpkgs.nixlore.dev>
References: <318338@nixpkgs.nixlore.dev> <318338.patch.ac2f1527c612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318338#discussion_r1632237709
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -201,6 +201,7 @@ let
>        MPISupport && cudaSupport && (mpi.cudatoolkit != cudaPackages.cudatoolkit);
>      "Magma cudaPackages does not match cudaPackages" =
>        cudaSupport && (effectiveMagma.cudaPackages != cudaPackages);
> +    "Rocm support is currently broken because `rocmPackages.hipblaslt` is broken. (2024-06-09)" = rocmSupport;

```
nix-repl> rocmPackages.hipblaslt
error: attribute 'hipblaslt' missing
       at «string»:1:1:
            1| rocmPackages.hipblaslt
             | ^
       Did you mean hipblas?
```

Super misleading, given that we don't even have it packaged at this time.
