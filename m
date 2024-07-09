From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Tue, 09 Jul 2024 14:36:04 +0000
Message-ID: <325540.rc1670644248@nixpkgs.nixlore.dev>
In-Reply-To: <325540.rc1669910949@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.rc1669910949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1670644248
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -114,6 +120,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      (makeBool "LLAMA_CLBLAST" clblastSupport)
>      (makeBool "LLAMA_VULKAN" vulkanSupport)
>      (makeBool "LLAMA_METAL" metalSupport)
> +    (lib.optionalString (nvidiaArch != "") "CUDA_DOCKER_ARCH=${nvidiaArch}")

> cudaPackages.flags.gencodes

I search on nixpkgs (https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20cudaPackages.flags.gencodes&type=code) can couldn't find any reference to `cudaPackages.flags.gencodes` anywhere (Besides this PR)?

Edit: Okay I figure it out and it was `cudaPackages.cudaFlags.gencode` instead
