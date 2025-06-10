From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Tue, 10 Jun 2025 20:50:23 +0000
Message-ID: <406568.rc2138746088@nixpkgs.nixlore.dev>
In-Reply-To: <406568.rc2137636984@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.rc2137636984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2138746088
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
> @@ -95,6 +95,26 @@ self: super: {
> [...]
> +        rocmSupport = false;
> +        # Not supported by architecture-specific feature sets, so disable for all.
> +        # Users can choose to build for family-specific feature sets if they wish.
> +        cudaForwardCompat = false;
> +        cudaCapabilities = [ cudaCapabilityInfo.cudaCapability ];
> +      };
> +    };
> +  }) self._cuda.bootstrapData.cudaCapabilityToInfo;

1. Agreed, switched to `db`.
2. We won't know until the DB PR is merged ;)
