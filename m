From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Mon, 26 Feb 2024 22:41:43 +0000
Message-ID: <289513.rc1503403942@nixpkgs.nixlore.dev>
In-Reply-To: <289513.rc1493841940@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev> <289513.rc1493841940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#discussion_r1503403942
X-GitHub-Login: philiptaron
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

How about this?

```suggestion
    mv $out/bin/main $out/bin/${finalAttrs.finalPackage.meta.mainProgram}
```
