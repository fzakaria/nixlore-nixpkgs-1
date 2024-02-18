From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Sun, 18 Feb 2024 21:57:31 +0000
Message-ID: <289513.rc1493855899@nixpkgs.nixlore.dev>
In-Reply-To: <289513.rc1493841940@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev> <289513.rc1493841940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#discussion_r1493855899
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -45,94 +85,64 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> +      ]
> +      ++ optionals metalSupport [ (cmakeFeature "CMAKE_C_FLAGS" "-D__ARM_FEATURE_DOTPROD=1") ]
> +      ++ optionals blasSupport [ (cmakeFeature "LLAMA_BLAS_VENDOR" "OpenBLAS") ];
> +
> +  # upstream plans on adding targets at the cmakelevel, remove those
> +  # additional steps after that
> +  postInstall = ''
> +    mv $out/bin/main $out/bin/llama

> really annoying to switch between something like ollama with llama.cpp from the upstream flake and nixpkgs, because of the different binary names

To be fair, it was the upstream's choice to use non-composable/generic names (these won't do for nixpkgs, imo). 👍🏻 that the name should be consistent with whatever `meta.mainProgram` is kept
