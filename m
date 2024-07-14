From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Sun, 14 Jul 2024 14:40:29 +0000
Message-ID: <323161.rc1677148592@nixpkgs.nixlore.dev>
In-Reply-To: <323161.rc1665249437@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.rc1665249437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1677148592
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

(I'm sorry, I force-pushed over this commit again, I mistakenly thought not changing the linker was going to work. But it does have to be set to lld.)
