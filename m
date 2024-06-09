From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.torchWithRocm: mark as broken
Date: Sun, 09 Jun 2024 00:25:33 +0000
Message-ID: <318338.rc1632137491@nixpkgs.nixlore.dev>
In-Reply-To: <318338.patch.ac2f1527c612@nixpkgs.nixlore.dev>
References: <318338@nixpkgs.nixlore.dev> <318338.patch.ac2f1527c612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318338#discussion_r1632137491
X-GitHub-Login: SomeoneSerge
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

Actually, the comment above the message could have been the message... also might be good to include the date (there's no standard afaik)
