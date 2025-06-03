From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 21:38:13 +0000
Message-ID: <406740.rc2124974558@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124974558
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/schema.nix b/pkgs/development/cuda-modules/_cuda/db/schema.nix
> @@ -0,0 +1,608 @@
> [...]
> +        in
> +        mkOption {
> +          type = attrsOf (types.nonEmptyListOf types.nonEmptyStr);
> +          description = ''
> +            `∷ CudaFamilyName ⇒ List CapabilityName`
> +
> +            Shorthand for compilation targets corresponding to each CUDA architecture family.
> +          '';

Worth noting that these cannot be blindly used together -- belonging to the same family doesn't mean capabilities can be built together (https://developer.nvidia.com/blog/nvidia-blackwell-and-nvidia-cuda-12-9-introduce-family-specific-architecture-features/).
