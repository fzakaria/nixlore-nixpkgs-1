From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: fix tests + minimize set of cloned submodules
Date: Wed, 12 Mar 2025 07:39:38 +0000
Message-ID: <374694.rc1990846963@nixpkgs.nixlore.dev>
In-Reply-To: <374694.rc1920922233@nixpkgs.nixlore.dev>
References: <374694@nixpkgs.nixlore.dev> <374694.rc1920922233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374694#discussion_r1990846963
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -42,25 +69,66 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: rec {
> [...]
>      (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
>    ];
>  
>    strictDeps = true;
> -  doCheck = false; # broken on Apple silicon computers
> +
> +  # Unsupported on non-4K page size kernels (e.g. Apple Silicon)
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

```suggestion
  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

  nativeCheckInputs = [ nasm ];
```
