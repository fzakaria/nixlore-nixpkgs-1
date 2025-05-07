From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 19:53:51 +0000
Message-ID: <404973.rc2078378996@nixpkgs.nixlore.dev>
In-Reply-To: <404973@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2078378996
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/fixups/cuda/cuda_nvcc.nix b/pkgs/development/cuda-modules/fixups/cuda/cuda_nvcc.nix
> @@ -0,0 +1,77 @@
> [...]
> +  # backend-stdenv.nix
> +
> +  postPatch =
> +    let
> +      nvvmReplace = lib.optionalString (cudaOlder "12.5") ''
> +        --replace-fail \
> +          '$(TOP)/$(_NVVM_BRANCH_)' \
> +          "''${!outputBin}/nvvm" \

H'm, has this forward-slash always been here? Seems dangerous, unless we never put `nvvmReplace` last
