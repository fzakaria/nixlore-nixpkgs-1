From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyml: fix LINK path in `polyc` script
Date: Fri, 19 Jul 2024 09:05:50 +0000
Message-ID: <328280.rc1684085092@nixpkgs.nixlore.dev>
In-Reply-To: <328280.patch.27480289f373@nixpkgs.nixlore.dev>
References: <328280@nixpkgs.nixlore.dev> <328280.patch.27480289f373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328280#discussion_r1684085092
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

How is that supposed to work when cross-compiling? The host platform may not be able to execute binaries for the build platform.

I think the package should be using `gcc` or `clang` in build inputs and fix whatever logic embeds build-time C++ compiler as a default for runtime.

(in any case, `$NIX_CC/bin/$CXX` instead of `command -v …`; a bit unrelated but also use `type -P` instead of `command -v` for PATH search)
