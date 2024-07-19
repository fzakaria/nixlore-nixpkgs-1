From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyml: fix LINK path in `polyc` script
Date: Fri, 19 Jul 2024 16:12:37 +0000
Message-ID: <328280.rc1684595960@nixpkgs.nixlore.dev>
In-Reply-To: <328280.rc1684085092@nixpkgs.nixlore.dev>
References: <328280@nixpkgs.nixlore.dev> <328280.rc1684085092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328280#discussion_r1684595960
X-GitHub-Login: someplaceguy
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

> The ${stdenv.cc.targetPrefix}c++ command refers to the stdenv compiler for the host platform, not the build platform.

Sorry, I think I got confused, and it's the other way around. I'll see how I can fix this (possibly with `substituteInPlace` on the `polyc` script, rather than overriding `$CXX` so as to not affect the build).
