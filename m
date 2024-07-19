From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyml: fix LINK path in `polyc` script
Date: Fri, 19 Jul 2024 16:08:14 +0000
Message-ID: <328280.rc1684591549@nixpkgs.nixlore.dev>
In-Reply-To: <328280.rc1684085092@nixpkgs.nixlore.dev>
References: <328280@nixpkgs.nixlore.dev> <328280.rc1684085092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328280#discussion_r1684591549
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

> How is that supposed to work when cross-compiling? The host platform may not be able to execute binaries for the build platform.

The `${stdenv.cc.targetPrefix}c++` command refers to the stdenv compiler for the host platform, not the build platform.

And as far as I can see, the `polyc` script is not used during the build. However, I cannot be sure of that, because cross-compilation of `polyml` is broken even without this PR.

> in any case, `$NIX_CC/bin/$CXX` instead of `command -v …`

I'd rather use `${stdenv.cc.targetPrefix}`, which [is documented in the nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#ssec-cross-cookbook) (in the cross-packaging cookbook, even), than `$NIX_CC`, which is undocumented.

> also use `type -P` instead of `command -v` for PATH search

OK, I'll change that.
