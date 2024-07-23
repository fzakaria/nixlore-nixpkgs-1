From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koboldcpp: fix CUDA_DOCKER_ARCH make flag
Date: Tue, 23 Jul 2024 19:31:15 +0000
Message-ID: <329426.rc1688611172@nixpkgs.nixlore.dev>
In-Reply-To: <329426.patch.db9fe54a3354@nixpkgs.nixlore.dev>
References: <329426@nixpkgs.nixlore.dev> <329426.patch.db9fe54a3354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329426#discussion_r1688611172
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -129,7 +129,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      (makeBool "LLAMA_CLBLAST" clblastSupport)
>      (makeBool "LLAMA_VULKAN" vulkanSupport)
>      (makeBool "LLAMA_METAL" metalSupport)
> -    (lib.optionals cublasSupport "CUDA_DOCKER_ARCH=sm_${builtins.head cudaArches}")
> +    (lib.optionals cublasSupport "CUDA_DOCKER_ARCH=${builtins.head cudaArches}")
>    ];

```suggestion
  ] ++ lib.optionals cublasSupport [ "CUDA_DOCKER_ARCH=${builtins.head cudaArches}" ];
```

I guess...
