From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: Use cudaPackages.backendStdenv if needed
Date: Thu, 02 Jan 2025 14:05:47 +0000
Message-ID: <366528.rc1900910761@nixpkgs.nixlore.dev>
In-Reply-To: <366528.rc1897861164@nixpkgs.nixlore.dev>
References: <366528@nixpkgs.nixlore.dev> <366528.rc1897861164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366528#discussion_r1900910761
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

> Why is your definition for "systematic"? If you ask me, the comment above explains the situation good enough.

We have several places in nixpkgs where we have to come up with an ad hoc name for a `callPackage` parameter, like this `overrideStdenv`, to simultaneously 1) provide a default with conditional logic, 2) ensure there's just one well-defined place to apply the override, 3) prevent the parameter from being substituted by an attribute in the parent scope. There's no way to guess the name of this ad hoc parameter other than by reading the source of the particular derivation. That's "unsystematic".

A systematic solution would be one that separates the "default values" as specified after `?`s in the lambdas from the "default values" as inherited from the parent scope, and from the overrides as passed to `callPackage` and to `.override`. In this case `.override { stdenv = ... ; }` would be just that, instead of `.override { effectiveStdenv = ...; }` or `.override { stdenv = ...; cudaPackages = ...; }`
