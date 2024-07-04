From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Thu, 04 Jul 2024 07:20:28 +0000
Message-ID: <323161.rc1665249437@nixpkgs.nixlore.dev>
In-Reply-To: <323161.patch.b843ef10197f@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.patch.b843ef10197f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1665249437
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
> @@ -23,7 +23,9 @@ rec {
>  
>      ccForHost = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
>      cxxForHost = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
> -    linkerForHost = if shouldUseLLD stdenv.targetPlatform
> +    linkerForHost = if stdenv.targetPlatform.isWasi
> +      then "${pkgsBuildHost.llvmPackages.bintools-unwrapped}/bin/${stdenv.cc.targetPrefix}wasm-ld"

The problem here is that
1. wasm-ld isn't included by bintools-wrapper. And even if add that, rustc seems to pass `-flavor wasm` to the linker, even though its path ends in `wasm-ld`.)
2. `ld.lld` from `bintools-unwrapped` would also work, but from what I understand, it works because rustc passes `-flavor wasm`, which is a legacy option. `ld.lld` from `bintools` chokes on that argument.
3. Using  `"${stdenv.cc}/bin/${stdenv.cc.targetPrefix}clang"` as a linker could work (must be "clang", not "cc" as used in `ccForHost`), but I have been unable to figure out how to explain to clang that the linker it should use is not named `wasm-ld` but `wasm32-unknown-wasi-wasm-ld` (it does have that in its search path already).

So this is the only solution I was able to come up with. Since the resulting binaries are statically linked and work, I don't suppose there's a big problem with not using the wrapped linkers.
