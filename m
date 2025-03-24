From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {llvm,triton-llvm}: fix nondeterministic hang
Date: Mon, 24 Mar 2025 09:40:01 +0000
Message-ID: <392651.rc2009810524@nixpkgs.nixlore.dev>
In-Reply-To: <392651.patch.f70e4e56f4c5@nixpkgs.nixlore.dev>
References: <392651@nixpkgs.nixlore.dev> <392651.patch.f70e4e56f4c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392651#discussion_r2009810524
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/triton-llvm/package.nix b/pkgs/by-name/tr/triton-llvm/package.nix
> @@ -125,8 +125,12 @@ stdenv.mkDerivation (finalAttrs: {
>      ncurses
>    ];
> 
> +  # https://github.com/llvm/llvm-project/issues/56336
>    preConfigure = ''
>      cd llvm
> +    cmakeFlagsArray+=(
> +      -DLLVM_LIT_ARGS="-svj$((NIX_BUILD_CORES < 4 ? $((NIX_BUILD_CORES > 0 ? NIX_BUILD_CORES : 4)) : 4)) --no-progress-bar"

This could be simplified, right?
```suggestion
      -DLLVM_LIT_ARGS="-svj$((NIX_BUILD_CORES > 0 && NIX_BUILD_CORES < 4 ? $NIX_BUILD_CORES : 4)) --no-progress-bar"
```
