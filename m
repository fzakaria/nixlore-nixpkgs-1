From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: fix cross build
Date: Fri, 27 Jun 2025 20:01:22 +0000
Message-ID: <414036.rc2172791024@nixpkgs.nixlore.dev>
In-Reply-To: <414036.rc2170543705@nixpkgs.nixlore.dev>
References: <414036@nixpkgs.nixlore.dev> <414036.rc2170543705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414036#discussion_r2172791024
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
> @@ -47,6 +50,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> +  # Needed for cross compilation to avoid check errors
> +  # https://github.com/NixOS/nixpkgs/issues/413910
> +  configureFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +    "kyua_cv_getopt_plus=yes"
> +    "kyua_cv_attribute_noreturn=yes"
> +    "kyua_cv_getcwd_works=yes"

> This probably needs a change to the stdenv bootstrap to use Bash from a previous stage to break the infinite recursion.

I don't know how to do this, how to proceed?

> Alternatively, try only adding bash to buildInputs when cross-compiling.

Is `stdenv.buildPlatform != stdenv.targetPlatform` the way to go?
