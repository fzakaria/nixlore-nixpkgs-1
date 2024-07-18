From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Thu, 18 Jul 2024 14:43:58 +0000
Message-ID: <323161.rc1682980752@nixpkgs.nixlore.dev>
In-Reply-To: <323161.rc1677436382@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.rc1677436382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1682980752
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
> @@ -23,8 +23,9 @@ rec {
>  
>      ccForHost = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
>      cxxForHost = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
> -    linkerForHost = if shouldUseLLD stdenv.targetPlatform
> -      && !stdenv.cc.bintools.isLLVM
> +    # For wasi: rustc passes lld-flavored args unless the compiler is named "clang". So use lld.

I dug around a bit (for options), here's a few things I found:

1. It's unlikely that rustc upstream will accept patches that recognize a `-cc` suffix as a compiler wrapping a linker, reason being that `-cc` might be anything, so it's unclear what arguments can be passed to it
2. cargo-auditable passes linker flags with `-Wl,` unconditionally ([src](https://github.com/rust-secure-code/cargo-auditable/blob/38b37332dfa3601f90608c1565fbd6e63bd6b08a/cargo-auditable/src/rustc_wrapper.rs#L64)) meaning we can't just use a plain linker as `linkerForHost`, it has to be invoked through a compiler as long as we want to use cargo-auditable.
3. 1 and 2 combined mean that some `if foo then bar else blubb` is necessary for `linkerFor…`.
4. Using clang as a linker may work, but it's mechanism for finding wasm-ld is not nice: It searches paths passed with `-B` for `<triple>-wasm-ld` and `wasm-ld` ([src](https://github.com/llvm/llvm-project/blob/ad7aeb0ff58ebd29f68adb85c64e8010639e2a76/clang/lib/Driver/Driver.cpp#L6219-L6226)). However, it doesn't properly normalize the triple, and just uses the `-target wasm32-wasi` argument it gets from rustc as is. Clang itself doesn't think that's a good state and does have a [TODO](https://github.com/llvm/llvm-project/blob/ad7aeb0ff58ebd29f68adb85c64e8010639e2a76/clang/lib/Driver/Driver.cpp#L6187) about this.
  (This might also be fixable in rustc, which does seem to have logic to not directly pass its own target name. But I havent looked into how that works.)
5. The way the linker gets passed from bintools to clang is:
   * LLVM bintools gets compiled
   * bintools-wrapper wraps it (currently not including wasm-ld) ([src](https://github.com/NixOS/nixpkgs/blob/999be9b3390bbff39f6adb9335f215c2b035744a/pkgs/build-support/bintools-wrapper/default.nix#L242-L245))
   * cc-wrapper symlinks that into ints own bin directory ([src](https://github.com/NixOS/nixpkgs/blob/f8b69469ae63cd405b22bff2a949ba5721a21017/pkgs/build-support/cc-wrapper/default.nix#L371-L374))
   * cc-wrapper's `add-flags.sh` passes the `-B` flag to its own bin dir ([src](https://github.com/NixOS/nixpkgs/blob/d1ae288c68a3a3455e46cbd7c35c0babb3485c79/pkgs/build-support/cc-wrapper/add-flags.sh#L30-L31))
6. 4+5 could in theory be worked around like [this](https://github.com/user-attachments/files/16284747/changerustlinker.patch.txt), but that's a far more terrible hack than what I've tried to do here.

So, the only way I see to get this to work cleanly is to submit a fix to clang for triple normalization, and then submit a PR to nixpkgs staging that switches to `if stdenv.cc.bintools.isLLVM then clang else gcc` (oh the rebuilds, I don't have hardware to test this), and then finally get back to this. I think that's above the level of difficulty I can manage.

If you've got any advice on how else I could approach this, please do tell.
