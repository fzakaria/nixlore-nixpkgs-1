From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Mon, 15 Jul 2024 12:12:59 +0000
Message-ID: <323161.rc1677729813@nixpkgs.nixlore.dev>
In-Reply-To: <323161.rc1677436382@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.rc1677436382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1677729813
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

After some digging. I think I found the [relevant part](https://github.com/rust-lang/rust/blob/adeb79d3f523dfc11a8e9db64ddfc5f546f650bb/compiler/rustc_target/src/spec/mod.rs#L314-L324). So `clang` or `gcc` as names would be recognized, but not `cc` (as set in `ccForHost`). I've revised the comment accordingly.
(Defaulting to lld without being wrapped in a compiler is [here](https://github.com/rust-lang/rust/blob/adeb79d3f523dfc11a8e9db64ddfc5f546f650bb/compiler/rustc_target/src/spec/base/wasm.rs#L90).)

Side notes:
* Since `cc` isn't recognized as anything by rust, the current setup for `ccForHost` is maybe not the best in general…?
* [This doccoment](https://doc.rust-lang.org/beta/nightly-rustc/rustc_target/spec/enum.LinkerFlavor.html) has some helpful insights.
