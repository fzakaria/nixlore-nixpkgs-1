From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Tue, 22 Jul 2025 03:25:01 +0000
Message-ID: <406568.rc2220937041@nixpkgs.nixlore.dev>
In-Reply-To: <406568.rc2220923464@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.rc2220923464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2220937041
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -51,6 +51,36 @@ let
> [...]
>  
> +  # We must use an instance of Nixpkgs where the CUDA package set we're building is the default; if we do not, members
> +  # of the versioned, non-default package sets may rely on (transitively) members of the default, unversioned CUDA
> +  # package set.
> +  # See `Using cudaPackages.pkgs` in doc/languages-frameworks/cuda.section.md for more information.
> +  pkgs' =
> +    let
> +      cudaPackagesUnversionedName = "cudaPackages";

Hmmm on the (hundred and) second thought... the bug here was that when we (`cudaPackages`) consumed `ucc`/`ucx` which we knew depended, in turn, on "us" we hadn't configured them with the appropriate overrides. Now we are doing this, but we pass the overrides using a "sledgehammer", i.e. via overlays. We could, in fact, just do the explicit local overrides. I'd argue it would be more in the current spirit of Nixpkgs to do that.

The proposed overalys-based approach is more systemic (ensures we don't forget local overrides again, ensures transitive dependencies are handled correctly) at the cost of introducing (another) layering violation
