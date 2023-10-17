From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ginkgo-hpc: init at 1.6.0
Date: Tue, 17 Oct 2023 06:32:47 +0000
Message-ID: <261155.rc1361570653@nixpkgs.nixlore.dev>
In-Reply-To: <261155.rc1361562085@nixpkgs.nixlore.dev>
References: <261155@nixpkgs.nixlore.dev> <261155.rc1361562085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261155#discussion_r1361570653
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/ginkgo-hpc/package.nix b/pkgs/by-name/gi/ginkgo-hpc/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    inherit (llvmPackages) openmp;
> +    cuda = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/cuda.nix { });
> +    hip = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/hip.nix { inherit rocmUnfree; });
> +    dpc = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/dpc.nix { });
> +    doc = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/doc.nix { });
> +    test = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/test.nix { });
> +    example = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/example.nix { });
> +    benchmark = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/benchmark.nix { });

So, unless I'm reading this completely wrong...
1. I need to make a scope like https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/cuda-packages.nix
2. I need to use ``makeScopeWithSplicing`` somehow?
