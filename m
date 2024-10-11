From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13: build from filtered monorepoSrc
Date: Fri, 11 Oct 2024 16:30:07 +0000
Message-ID: <347887.rc1797190494@nixpkgs.nixlore.dev>
In-Reply-To: <347887.patch.db577879ecd9@nixpkgs.nixlore.dev>
References: <347887@nixpkgs.nixlore.dev> <347887.patch.db577879ecd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347887#discussion_r1797190494
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lld/default.nix b/pkgs/development/compilers/llvm/common/lld/default.nix
> @@ -19,21 +19,23 @@ let
> [...]
>        '(''${LLVM_MAIN_SRC_DIR}/' '('
>      mkdir -p libunwind/include
>      tar -xf "${libunwind.src}" --wildcards -C libunwind/include --strip-components=2 "libunwind-*/include/"
> -  '' + lib.optionalString (lib.versions.major release_version == "13" && stdenv.hostPlatform.isDarwin) ''
> +  '' + lib.optionalString (lib.versions.major release_version == "13") ''
>      substituteInPlace MachO/CMakeLists.txt --replace \
>        '(''${LLVM_MAIN_SRC_DIR}/' '(../'
>    '';

I was curious why this was needed; just for posterity:
  - lld 13 (and older) use `llvm-config` to find `LLVM_MAIN_SRC_DIR` ([here](https://github.com/llvm/llvm-project/blame/d7b669b3a30345cfcdb2fde2af6f48aa4b94845d/lld/CMakeLists.txt#L9-L31)); in our case this doesn't work because `llvm-config --src-root` doesn't actually exist (it's the tmp dir used to build the llvm derivation). Hence the `substituteInPlace` for lld 12 and lld 13
  - lld 14 had John's patches for standalone builds ([1](https://github.com/llvm/llvm-project/commit/a1da5f3c2d65b198b79b90f9dbd2037837623328), [2](https://github.com/llvm/llvm-project/commit/319f4b2d52e31b000db75a0a2484b5f2ab90534a)) that use `../llvm` for `LLVM_MAIN_SRC_DIR` when `llvm-config` is not specified; we still specify `LLVM_CONFIG_PATH` for lld ≤14 though so [`fix-root-src-dir.patch`](https://github.com/NixOS/nixpkgs/blob/7df8f7c90d5d3b3a234657eb3daa955b550531b9/pkgs/development/compilers/llvm/14/lld/fix-root-src-dir.patch) is our workaround
