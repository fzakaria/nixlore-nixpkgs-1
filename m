From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Fri, 03 Jan 2025 22:04:24 +0000
Message-ID: <366528.rc1902200952@nixpkgs.nixlore.dev>
In-Reply-To: <366528.rc1897861164@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev> <366528.rc1897861164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#discussion_r1902200952
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
> @@ -44,9 +45,22 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +let
> +  # Ease adding CUDA support. See:
> +  # https://github.com/lammps/lammps/issues/4420
> +  stdenv' =
> +    if overrideStdenv && (config.cudaSupport || ((extraCmakeFlags.GPU_API or "") == "cuda")) then

> I just thought of another idea that @NixOS/cuda-maintainers might like: Add a setup hook to cudaPackages.cudatoolkit that would prevent it from being compiled with a gcc --version lower then cudaPackages.backendStdenv.cc.version!

Yes, this conversation also made me think in this direction
