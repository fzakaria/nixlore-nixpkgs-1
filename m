From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 23:25:10 +0000
Message-ID: <404973.rc2078651406@nixpkgs.nixlore.dev>
In-Reply-To: <404973.patch.ab39a0fffaaa@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.patch.ab39a0fffaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2078651406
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

Do you know for sure that moving things up to the let-in makes a difference? I mean if you `import ./foo.nix a b c d` and all of `a b c d` come from the outermost scope (independent of `self`), can't Nix figure out that it doesn't need to re-parse/re-import stuff?
