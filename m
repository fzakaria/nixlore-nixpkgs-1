From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 1.6.2 -> 1.7.1
Date: Tue, 19 Mar 2024 07:01:58 +0000
Message-ID: <296653.rc1529829865@nixpkgs.nixlore.dev>
In-Reply-To: <296653.patch.b0b91133dc59@nixpkgs.nixlore.dev>
References: <296653@nixpkgs.nixlore.dev> <296653.patch.b0b91133dc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296653#discussion_r1529829865
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix
> @@ -18,31 +21,31 @@ rustPlatform.buildRustPackage {
> [...]
>    ];
>  
> +  # Default features include mini dashboard which downloads something from the internet.
> +  buildNoDefaultFeatures = true;
> +
> +  # WIP
> +  # buildFeatures = lib.optional cudaSupport ["cuda"];
> +  # env.CUDA_ROOT = lib.optionalString cudaSupport "${cudaPackages}";

This will probably be `symlinkJoin { ...; paths = with cudaPackages; [ (forBuild cuda_nvcc) cuda_cudart ... ]; }` where `forBuild = p: p.__spliced.pkgsBuildHost or p`
