From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 23:29:19 +0000
Message-ID: <404973.rc2078654432@nixpkgs.nixlore.dev>
In-Reply-To: <404973.rc2078651406@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.rc2078651406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2078654432
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -20,13 +20,35 @@
> [...]
> +
> +  # Extension-building functions
> +  mkMultiplexExtension = import ../development/cuda-modules/generic-builders/multiplex.nix;
> +  mkCudaExtension = import ../development/cuda-modules/cuda/extension.nix;
> +  mkCudaSamplesExtension = import ../development/cuda-modules/cuda-samples/extension.nix;
> +  mkCudaLibrarySamplesExtension = import ../development/cuda-modules/cuda-library-samples/extension.nix;
> +  mkCuTensorExtension = import ../development/cuda-modules/cutensor/extension.nix;
> +  mkCuSparseLtExtension = import ../development/cuda-modules/cusparselt/extension.nix;

Honestly, unless there's a minimal example that was already benchmarked and that demonstrates the issue, I'd say let's go with for the cleanest looks and optimize performance later
