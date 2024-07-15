From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Mon, 15 Jul 2024 14:17:34 +0000
Message-ID: <323161.rc1677907631@nixpkgs.nixlore.dev>
In-Reply-To: <323161.rc1677436382@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.rc1677436382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1677907631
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

Given that there are other options, I really don't think we should expand the hack of using a custom linker for rustc.  Either fixing this in rustc, or fixing ccForHost would be real fixes, not a hack like this.
