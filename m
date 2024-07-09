From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Tue, 09 Jul 2024 07:35:11 +0000
Message-ID: <325540.rc1669910949@nixpkgs.nixlore.dev>
In-Reply-To: <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1669910949
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -114,6 +120,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      (makeBool "LLAMA_CLBLAST" clblastSupport)
>      (makeBool "LLAMA_VULKAN" vulkanSupport)
>      (makeBool "LLAMA_METAL" metalSupport)
> +    (lib.optionalString (nvidiaArch != "") "CUDA_DOCKER_ARCH=${nvidiaArch}")

Code-searching the upstream repo, I don't see any references to the variable other than https://github.com/LostRuins/koboldcpp/blob/7499a6bd4b714aa1bb43284ed87ccf072faa3825/Makefile#L172-L174

Makes me wonder if we should instead set NVCC_APPEND_FLAGS so we can represent a _list_ of gencodes (`cudaPackages.flags.gencodes`).
