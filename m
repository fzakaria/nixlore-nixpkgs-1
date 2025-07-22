From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Tue, 22 Jul 2025 03:01:47 +0000
Message-ID: <406568.rc2220905093@nixpkgs.nixlore.dev>
In-Reply-To: <406568.patch.d43affbd43c3@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.patch.d43affbd43c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2220905093
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
> @@ -95,6 +95,36 @@ self: super: {
> [...]
> +          # Users can choose to build for family-specific feature sets if they wish.
> +          cudaForwardCompat = false;
> +          cudaCapabilities = [ cudaCapability ];
> +        };
> +      };
> +    }) (lib.attrNames self._cuda.db.cudaCapabilityToInfo)
> +  );
> +

FTR we'd discussed this with Connor, and it is a known concern that we here are bending the Nixpkgs' "public API" to compensate for Nix's CLI UX issues. This is somewhat evidenced by there being no in-tree consumers for selecting specific CUDA architectures. Still the intuitive way to achieve the desired UX "now", and I can't really judge what's worth what...

As such, even today this UX kinda could be implemented in a separate layer. Like we could literally write a builder-pattern wrapper for nixpkgs going like `(foo.buildPlatform.x86_64-linux.hostPlatform.aarch64-linux.cuda."86".withOverlay (fi: pre: ...)).result`, and a cli tool around such wrapper.
