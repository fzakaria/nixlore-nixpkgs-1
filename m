From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.llvm: refactor
Date: Wed, 19 Mar 2025 15:06:43 +0000
Message-ID: <389873.rc2003578726@nixpkgs.nixlore.dev>
In-Reply-To: <389873.patch.8b2100478002@nixpkgs.nixlore.dev>
References: <389873@nixpkgs.nixlore.dev> <389873.patch.8b2100478002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389873#discussion_r2003578726
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -48,663 +45,801 @@ let
> [...]
> +          ];
> +      in
> +      flagsForLlvmConfig
> +      ++ [
> +        (lib.cmakeBool "LLVM_INSTALL_UTILS" true) # Needed by rustc
> +        (lib.cmakeBool "LLVM_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
> +        (lib.cmakeBool "LLVM_ENABLE_FFI" true)
> +        (lib.cmakeFeature "LLVM_HOST_TRIPLE" "${stdenv.hostPlatform.config}")

```suggestion
        (lib.cmakeFeature "LLVM_HOST_TRIPLE" stdenv.hostPlatform.config)
```

Same applies to some other options.
