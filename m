From: "shuni64" <shuni64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 20 Jan 2025 20:20:22 +0000
Message-ID: <367695.rc1922818955@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1922818955
X-GitHub-Login: shuni64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
> @@ -1,142 +1,500 @@
> [...]
> -  libcxx = callPackage ./stage-2/libcxx.nix {
> -    inherit rocmUpdateScript;
> -    stdenv = rStdenv;
> -  };
> -  compiler-rt = callPackage ./stage-2/compiler-rt.nix {
> -    inherit rocmUpdateScript llvm;
> -    stdenv = rStdenv;
> +  inherit (llvmPackagesRocm) compiler-rt compiler-rt-libc;

```suggestion
  compiler-rt-libc = llvmPackagesRocm.compiler-rt-libc.overrideAttrs (old: {
    patches = old.patches ++ [
      (fetchpatch {
        name = "Fix-missing-main-function-in-float16-bfloat16-support-checks.patch";
        url = "https://github.com/ROCm/llvm-project/commit/68d8b3846ab1e6550910f2a9a685690eee558af2.patch";
        hash = "sha256-Db+L1HFMWVj4CrofsGbn5lnMoCzEcU+7q12KKFb17/g=";
        relative = "compiler-rt";
      })
    ];
  });
  compiler-rt = compiler-rt-libc;
```
The ollama issue seems to be caused by an ABI mismatch in the `_Float16` type.
Other than bad output from ollama this also manifests in some f16-related tests failing, both in rocblas and in llama.cpp.
The details are in the commit that resolves this: https://github.com/ROCm/llvm-project/commit/68d8b3846ab1e6550910f2a9a685690eee558af2
