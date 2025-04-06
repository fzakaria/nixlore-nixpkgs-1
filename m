From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: fix tests + minimize set of cloned submodules
Date: Sun, 06 Apr 2025 00:47:04 +0000
Message-ID: <374694.rc2030003506@nixpkgs.nixlore.dev>
In-Reply-To: <374694.patch.0ce1f02b4077@nixpkgs.nixlore.dev>
References: <374694@nixpkgs.nixlore.dev> <374694.patch.0ce1f02b4077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374694#discussion_r2030003506
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -38,23 +65,42 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: rec {
> [...]
>      (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
>    ];
>  
>    strictDeps = true;
> -  doCheck = false; # broken on Apple silicon computers
> +
> +  # Unsupported on non-4K page size kernels (e.g. Apple Silicon)
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

Also can you clarify what this line is meant to do? `doCheck` is false by default, this sets it to true if the `buildPlatform` can execute the `hostPlatform`, which is only the case for native builds (as from my understanding [check-phase never runs in cross-compilation anyway][1]). So wouldn't it be simpler to just put `doCheck = true;` ? Or leave it out for the default behavior of no check (to speed up compiling), and only run tests on package updates? Then can remove the `stdenv` from the arguments as well.

[1]: https://nixos.org/manual/nixpkgs/stable/#var-stdenv-doCheck
