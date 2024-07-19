From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyml: fix LINK path in `polyc` script
Date: Fri, 19 Jul 2024 18:07:03 +0000
Message-ID: <328280.rc1684763842@nixpkgs.nixlore.dev>
In-Reply-To: <328280.rc1684085092@nixpkgs.nixlore.dev>
References: <328280@nixpkgs.nixlore.dev> <328280.rc1684085092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328280#discussion_r1684763842
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/polyml/default.nix b/pkgs/development/compilers/polyml/default.nix
> @@ -25,6 +25,11 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = lib.optional stdenv.isDarwin autoreconfHook;
>  
> +  preConfigure = ''
> +    # Needed to fix g++'s path in polyc
> +    export CXX="$(command -v ${stdenv.cc.targetPrefix}c++)"

>However, I cannot be sure of that, because cross-compilation of polyml is broken even without this PR.

Fair enough, but it’s relatively easy to fix (i.e. convince generated `./polyimport`, `./poly` wrapper scripts to use an emulator).

```console
$ uname -m
aarch64
$ file $out/bin/poly
[REDACTED]/nixpkgs/outputs/out/bin/poly: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/v74n672akwg6pc3cjhd2lr3bakdfvb2m-glibc-x86_64-unknown-linux-gnu-2.39-52/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.10.0, not stripped
```

>possibly with substituteInPlace on the polyc script

Perhaps replace `@CXX@` in postPatch with either unambiguous variable set from `configure.ac`, or simply replace with path to the C++ compiler.

>The ${stdenv.cc.targetPrefix}c++ command refers to the stdenv compiler for the host platform, not the build platform.

`targetPrefix` doesn’t refer to anything on its own, it’s an alias for platform’s `config` attribute.

https://github.com/NixOS/nixpkgs/blob/b098e0c792c4aa5af5b8b698b840383f045f8ab7/pkgs/build-support/cc-wrapper/default.nix#L96

In this case, `${stdenv.cc.targetPrefix}c++` is the program name of the C++ compiler for host platform that **runs on build platform**. However, PolyML needs a compiler that **runs on host platform** (and I assume **builds for target platform**, i.e. buildInputs, host → target, see https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies-propagated).
