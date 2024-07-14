From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Sun, 14 Jul 2024 12:52:17 +0000
Message-ID: <325540.rc1677129629@nixpkgs.nixlore.dev>
In-Reply-To: <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1677129629
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -105,15 +106,13 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> -
>    makeFlags = [
>      (makeBool "LLAMA_OPENBLAS" openblasSupport)
>      (makeBool "LLAMA_CUBLAS" cublasSupport)
>      (makeBool "LLAMA_CLBLAST" clblastSupport)
>      (makeBool "LLAMA_VULKAN" vulkanSupport)
>      (makeBool "LLAMA_METAL" metalSupport)
> +    (lib.optionalString cublasSupport "CUDA_DOCKER_ARCH=sm_${builtins.head arches}")

FYI: This adds two extra spaces onto the command line; `++ optionals cublasSupport [ "..." ]` doesn't
