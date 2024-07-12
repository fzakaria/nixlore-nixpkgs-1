From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Fri, 12 Jul 2024 01:27:19 +0000
Message-ID: <325540.rc1674942266@nixpkgs.nixlore.dev>
In-Reply-To: <325540.rc1674911625@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.rc1674911625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1674942266
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -28,38 +29,53 @@
>  
>    metalSupport ? stdenv.isDarwin && stdenv.isAarch64,
>  
> +  # You can find a full list here: https://arnon.dk/matching-sm-architectures-arch-and-gencode-for-various-nvidia-cards/
> +  # For example if you're on an GTX 1080 that means you're using "Pascal" and you need to pass "6.0"
> +  cudaCapabilities ? cudaPackages.cudaFlags.cudaCapabilities or [ ],

Sure, but to be clear, this will be (unless upstream sneaks in some more flags in the buid script) only compatible with a single generation of GPUs, i.e. I think this will leave out the PTX code which could be jit-ed at runtime for other/newer GPUs
