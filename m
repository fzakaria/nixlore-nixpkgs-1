From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Wed, 10 Jul 2024 02:59:17 +0000
Message-ID: <323161.rc1671547127@nixpkgs.nixlore.dev>
In-Reply-To: <323161.rc1665249437@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.rc1665249437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1671547127
X-GitHub-Login: Mic92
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

I would at least leave a comment why we are doing this for now, potentially combined with the error message.
