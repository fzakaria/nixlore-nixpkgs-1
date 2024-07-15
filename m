From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Mon, 15 Jul 2024 13:02:11 +0000
Message-ID: <323161.rc1677794135@nixpkgs.nixlore.dev>
In-Reply-To: <323161.rc1677436382@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.rc1677436382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1677794135
X-GitHub-Login: alyssais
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

It might also make sense to teach Rust to understand "cc", as it's not exactly a Nixpkgs-specific convention.
