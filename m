From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Thu, 14 Dec 2023 23:44:46 +0000
Message-ID: <274319.rc1427412139@nixpkgs.nixlore.dev>
In-Reply-To: <274319.patch.9bebd9e72d6b@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev> <274319.patch.9bebd9e72d6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#discussion_r1427412139
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -69,14 +69,7 @@ let
> [...]
> -        # SaxPy is only available after 11.4 because it requires redistributable versions of CUDA libraries.
> -        saxpy = attrsets.optionalAttrs (strings.versionAtLeast cudaVersion "11.4") (
> -          final.callPackage ../development/cuda-modules/saxpy {}
> -        );
> -      }
> -      # NCCL is not supported on Jetson, because it does not use NVLink or PCI-e for inter-GPU communication.
> -      # https://forums.developer.nvidia.com/t/can-jetson-orin-support-nccl/232845/9
> -      // attrsets.optionalAttrs (!flags.isJetsonBuild) {

Love seeing all-packages get simpler.
