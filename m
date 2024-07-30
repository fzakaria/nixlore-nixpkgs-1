From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: drop outdated aliases
Date: Tue, 30 Jul 2024 07:53:04 +0000
Message-ID: <331017.rc1696494684@nixpkgs.nixlore.dev>
In-Reply-To: <331017.patch.2a94466c639f@nixpkgs.nixlore.dev>
References: <331017@nixpkgs.nixlore.dev> <331017.patch.2a94466c639f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331017#discussion_r1696494684
X-GitHub-Login: SomeoneSerge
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

```suggestion
    # This used to be a deep package set comparison, but it made it evaluation too strict. This was bad e.g. for cudaPackages' `aliases.nix`.
    "Magma cudaPackages does not match cudaPackages. To apply overrides consistently, use overlays" =
      cudaSupport && (effectiveMagma.cudaPackages.cudaVersion != cudaPackages.cudaVersion);
```
