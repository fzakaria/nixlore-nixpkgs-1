From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Thu, 02 Jan 2025 11:45:19 +0000
Message-ID: <366528.rc1900796991@nixpkgs.nixlore.dev>
In-Reply-To: <366528.rc1897861164@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev> <366528.rc1897861164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#discussion_r1900796991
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

> `-DGPU_API=cuda`

Our `overrideXXXX` zoo is undeniably a source of infinite pain, but I think for now it's reasonable to say that in these cases "the user is on their own" and they should just use `overrideAttrs` to add `-D` flags manually.

The `if cudaSupport then backendStdenv else stdenv` is an unfortunate pattern since the user now has to `.override {` both `stdenv = ...;` and `cudaPackages = ...; }` to be sure their argument isn't silently ignored, and your `overrideStdenv` solution helps with that but not in a systematic way . Maybe we're better off without it and should build towards changing the `callPackage` mechanism instead
