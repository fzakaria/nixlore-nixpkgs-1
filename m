From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Thu, 11 Jul 2024 18:04:54 +0000
Message-ID: <325540.rc1674446887@nixpkgs.nixlore.dev>
In-Reply-To: <325540.rc1669890582@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.rc1669890582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1674446887
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -28,6 +29,9 @@
>  
>    metalSupport ? stdenv.isDarwin && stdenv.isAarch64,
>  
> +  # You can find a full list here: https://arnon.dk/matching-sm-architectures-arch-and-gencode-for-various-nvidia-cards/
> +  nvidiaArch ? "",

> There actually is a plan to extend `cudaPackages.setupCudaHook` to set the relevant flags automatically (like `CMAKE_CUDA_ARCHITECTURES`, etc), but right now downstream derivations are expected to set these ad hoc

I guess until that becomes a thing, I could use a hack to expect an array with one string in it *(the user is suppose to pass an array with single string that's their "capability")*, match it with `lib.any` against `cudaPackages.cudaFlags.cudaCapabilities`, and pass it down if it matches. I think this would still comply with the `config.cudaCapabilities = [..];` part.

Do you have any suggestions, or is that good enough for now?
