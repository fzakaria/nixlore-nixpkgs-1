From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Fri, 12 Jul 2024 01:16:30 +0000
Message-ID: <325540.rc1674925245@nixpkgs.nixlore.dev>
In-Reply-To: <325540.rc1674911625@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.rc1674911625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1674925245
X-GitHub-Login: 4evy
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

Looking at: https://github.com/LostRuins/koboldcpp/blob/7499a6bd4b714aa1bb43284ed87ccf072faa3825/examples/llava/MobileVLM-README.md?plain=1#L197

It it seems like that's the way to do it? I will go with `builtins.head cudaPackages.cudaFlags.realArches`
