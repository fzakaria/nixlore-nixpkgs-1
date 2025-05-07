From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Wed, 07 May 2025 20:23:23 +0000
Message-ID: <404973.rc2078436657@nixpkgs.nixlore.dev>
In-Reply-To: <404973.rc2078424774@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.rc2078424774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2078436657
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -127,30 +143,53 @@ let
> [...]
>          releasesModule = ../development/cuda-modules/tensorrt/releases.nix;
>          shimsFn = ../development/cuda-modules/tensorrt/shims.nix;
> -        fixupFn = ../development/cuda-modules/tensorrt/fixup.nix;
>        })
> -      (callPackage ../development/cuda-modules/cuda-samples/extension.nix { inherit cudaVersion; })
> -      (callPackage ../development/cuda-modules/cuda-library-samples/extension.nix { })
> +      (import ../development/cuda-modules/cuda-samples/extension.nix { inherit cudaVersion lib stdenv; })
> +      (import ../development/cuda-modules/cuda-library-samples/extension.nix { inherit lib stdenv; })

Why convert them to `import`? Because we benefit directly from import caching, rather than hiding `import` inside of a `callPackage`.
