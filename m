From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: drop outdated aliases
Date: Tue, 30 Jul 2024 09:27:29 +0000
Message-ID: <331017.rc1696643387@nixpkgs.nixlore.dev>
In-Reply-To: <331017.rc1696494684@nixpkgs.nixlore.dev>
References: <331017@nixpkgs.nixlore.dev> <331017.rc1696494684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331017#discussion_r1696643387
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -203,7 +203,7 @@ let
>      "MPI cudatoolkit does not match cudaPackages.cudatoolkit" =
>        MPISupport && cudaSupport && (mpi.cudatoolkit != cudaPackages.cudatoolkit);
>      "Magma cudaPackages does not match cudaPackages" =
> -      cudaSupport && (effectiveMagma.cudaPackages != cudaPackages);
> +      cudaSupport && (effectiveMagma.cudaPackages.cudaVersion != cudaPackages.cudaVersion);

Done this, but tweaked the wording a bit.
