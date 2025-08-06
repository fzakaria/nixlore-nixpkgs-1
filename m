From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Fix compiler-rt missing sanitizers when using useLLVM
Date: Wed, 06 Aug 2025 10:25:20 +0000
Message-ID: <297144.rc2256712889@nixpkgs.nixlore.dev>
In-Reply-To: <297144.patch.344902e09835@nixpkgs.nixlore.dev>
References: <297144@nixpkgs.nixlore.dev> <297144.patch.344902e09835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297144#discussion_r2256712889
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -601,40 +667,57 @@ let
> [...]
> -            stdenv.hostPlatform.useLLVM or false
> -            || (
> +      compiler-rt-libc = callPackage ./compiler-rt (
> +        let
> +          # temp rename to avoid infinite recursion
> +          stdenv =
> +            if args.stdenv.hostPlatform.useLLVM or false then
> +              overrideCC args.stdenv buildLlvmTools.clangWithLibcAndBasicRtAndLibcxx

I'm pretty sure this caused #380604.
```diff
-overrideCC stdenv buildLlvmTools.clangNoCompilerRtWithLibc
+overrideCC args.stdenv buildLlvmTools.clangWithLibcAndBasicRtAndLibcxx
```
Compare the following. The latter depends on `compiler-rt-no-libc`, `libcxx`, `libunwind` and `glibc`.
```console
$ nix-tree --derivation nixpkgs/42acd4b779cae9c379008c9d3fed7b4f3eea955f\#pkgsLLVM.llvmPackages.compiler-rt.stdenv.cc
$ nix-tree --derivation nixpkgs/7043e14baac7db2a9cfaf23043ef94501269f42a\#pkgsLLVM.llvmPackages.compiler-rt.stdenv.cc
```
