From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ginkgo-hpc: init at 1.6.0
Date: Tue, 17 Oct 2023 06:45:24 +0000
Message-ID: <261155.rc1361581654@nixpkgs.nixlore.dev>
In-Reply-To: <261155.rc1361562607@nixpkgs.nixlore.dev>
References: <261155@nixpkgs.nixlore.dev> <261155.rc1361562607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261155#discussion_r1361581654
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/ginkgo-hpc/package.nix b/pkgs/by-name/gi/ginkgo-hpc/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  passthru = {
> +    inherit mpi;
> +    inherit (llvmPackages) openmp;
> +    cuda = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/cuda.nix { });
> +    hip = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/hip.nix { inherit rocmUnfree; });
> +    dpc = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/dpc.nix { });
> +    doc = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/doc.nix { });
> +    test = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/test.nix { });

The ``test`` sub-derivation just builds the tests, we have to use ``impureTests`` for actually running them.
This is because said tests require a GPU.
