From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Thu, 22 May 2025 12:07:49 +0000
Message-ID: <406531.rc2102398666@nixpkgs.nixlore.dev>
In-Reply-To: <406531.patch.688e14d21a38@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.patch.688e14d21a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2102398666
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2726,6 +2726,21 @@ with pkgs;
> [...]
> +  #
> +  # Since this attribute set is used to construct the CUDA package sets, it must exist outside the fixed point of the
> +  # package sets. Make these attributes available directly in the package set construction could cause confusion if
> +  # users override the attribute set with the expection that changes will be reflected in the enclosing CUDA package
> +  # set. To avoid this, we declare `_cuda` and inherit its members here, at top-level. (This also allows us to benefit
> +  # from import caching, as it should be evaluated once per system, rather than per-system and CUDA package set.)
> +  _cuda = import ../development/cuda-modules/_cuda;
> +  inherit (_cuda) cudaData cudaLib cudaFixups;

These we should keep private. That's how we communicate these are free to change in any branch
