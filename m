From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Tue, 10 Jun 2025 11:24:31 +0000
Message-ID: <406568.rc2137636984@nixpkgs.nixlore.dev>
In-Reply-To: <406568.patch.d43affbd43c3@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.patch.d43affbd43c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2137636984
X-GitHub-Login: SomeoneSerge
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

1. Why `bootstrapData` rather than the merged `db`?
2. If we use the merged `db`, do we increase the top-level pkgs' eval cost?
