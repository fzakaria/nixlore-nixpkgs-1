From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.torchWithRocm: mark as broken
Date: Sun, 09 Jun 2024 11:11:25 +0000
Message-ID: <318338.rc1632237463@nixpkgs.nixlore.dev>
In-Reply-To: <318338.rc1632137491@nixpkgs.nixlore.dev>
References: <318338@nixpkgs.nixlore.dev> <318338.rc1632137491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318338#discussion_r1632237463
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -201,6 +201,8 @@ let
>        MPISupport && cudaSupport && (mpi.cudatoolkit != cudaPackages.cudatoolkit);
>      "Magma cudaPackages does not match cudaPackages" =
>        cudaSupport && (effectiveMagma.cudaPackages != cudaPackages);
> +    # torch requires hipblaslt, but the following is apparenly broken
> +    "Rocm support is currently broken" = rocmSupport;

<del>What does" but the following is apparently broken" mean? The package seems to be missing in its entirety.<del>

Nvm, this was in response to an old diff.
