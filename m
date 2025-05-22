From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Thu, 22 May 2025 01:46:56 +0000
Message-ID: <406531.rc2101464226@nixpkgs.nixlore.dev>
In-Reply-To: <406531@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2101464226
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/data/cuda.nix b/pkgs/development/cuda-modules/_cuda/data/cuda.nix
> @@ -0,0 +1,355 @@
> [...]
> +      "10.1f"
> +      "10.3"
> +      "10.3a"
> +      "10.3f"
> +    ];
> +    ```
> +  */
> +  allSortedCudaCapabilities = lib.sort lib.versionOlder (lib.attrNames cudaData.cudaCapabilityToInfo);

Just one last bit: let's move `_cuda/data` to something like `_cuda/static-data` (`_cuda/seed-data`), otherwise it'll be a mass rename in the next PR.

I'll then move `allSortedCudaCapabilities` to "db" and remove `cudaData` from the arguments here, so that the "static" bit is free of fixpoints. The motivation for giving the "db" (rather than `cudaData`) a short name is that it's the finalized and validated fixpoint that we only ever want to consume.

> `fixups` now `cudaFixups`

We only need to disambiguate `lib`, otherwise there's no need for tautology like `_cuda.cudaFixups`? Even `cudaLib` we could consume as `_cuda.lib`
