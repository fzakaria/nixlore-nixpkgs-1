From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cuda-modules: rewrite setup hooks
Date: Fri, 19 Apr 2024 18:11:27 +0000
Message-ID: <302694.rc1572741069@nixpkgs.nixlore.dev>
In-Reply-To: <302694.patch.f59c48147110@nixpkgs.nixlore.dev>
References: <302694@nixpkgs.nixlore.dev> <302694.patch.f59c48147110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302694#discussion_r1572741069
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/aliases.nix b/pkgs/development/cuda-modules/aliases.nix
> @@ -15,4 +14,8 @@ in
>    autoAddOpenGLRunpathHook =
>      mkRenamed "autoAddOpenGLRunpathHook" "pkgs.autoAddDriverRunpath"
>        final.pkgs.autoAddDriverRunpath; # Added 2024-03-30
> +  markForCudatoolkitRootHook =
> +    mkRenamed "markForCudatoolkitRootHook" "cudaPackages.markForCudatoolkitRoot"
> +      final.markForCudatoolkitRoot; # Added 2024-04-19
> +  setupCudaHook = mkRenamed "setupCudaHook" "cudaPackages.setupCuda" final.setupCuda; # Added 2024-04-19

I remember a discussion about this, and I agree there's little point in having the suffix, and it's ok not to have it... I don't know why bother renaming old stuff, but no strong opinions here on my part
