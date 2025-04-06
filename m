From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: fix tests + minimize set of cloned submodules
Date: Sun, 06 Apr 2025 08:28:49 +0000
Message-ID: <374694.rc2030080037@nixpkgs.nixlore.dev>
In-Reply-To: <374694.rc2030003506@nixpkgs.nixlore.dev>
References: <374694@nixpkgs.nixlore.dev> <374694.rc2030003506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374694#discussion_r2030080037
X-GitHub-Login: kuruczgy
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

> buildPlatform can execute the hostPlatform, which is only the case for native builds

`x86_64-linux` can execute `i686-linux` AFAIK.

> as from my understanding [check-phase never runs in cross-compilation anyway](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-doCheck)

The manual is being a bit imprecise here, the exact behavior is this:
https://github.com/NixOS/nixpkgs/blob/59e663d00c2ab3cac67182eb24a1e9a6e2ab3e3a/pkgs/stdenv/generic/make-derivation.nix#L298

So right now, `doCheck = true` and `doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform` are exactly equivalent.

Asked about this on matrix in `#dev:nixos.org`, the answer I got for which one to use is to "just do whatever you feel like :)" (I also pinged you if you want to read the whole discussion there.)

Anyway I am also leaning towards `doCheck = true` because "Then can remove the `stdenv` from the arguments as well."

If I do an update of this PR (e.g. a rebase if https://github.com/NixOS/nixpkgs/pull/396450 gets merged first), I can change this.
