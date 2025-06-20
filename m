From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xtensor-blas: init at 0.21.0
Date: Fri, 20 Jun 2025 21:39:21 +0000
Message-ID: <417857.rc2159692111@nixpkgs.nixlore.dev>
In-Reply-To: <417857.patch.bed3f503627c@nixpkgs.nixlore.dev>
References: <417857@nixpkgs.nixlore.dev> <417857.patch.bed3f503627c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417857#discussion_r2159692111
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtensor-blas/package.nix b/pkgs/by-name/xt/xtensor-blas/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ctestCheckHook
> +    openblas
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_TESTS" true)

Maybe this should be gated behind `doCheck`? The common idiom to accomplish this is:

```suggestion
    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
```

the `finalPackage` is necessary for disabling tests for cross-compilation https://github.com/NixOS/nixpkgs/blob/0acc2fefb80be812447e77d33def802e4e41073b/pkgs/stdenv/generic/make-derivation.nix#L324
