From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: fix cross build
Date: Sun, 29 Jun 2025 22:08:11 +0000
Message-ID: <414036.rc2173942758@nixpkgs.nixlore.dev>
In-Reply-To: <414036.rc2170543705@nixpkgs.nixlore.dev>
References: <414036@nixpkgs.nixlore.dev> <414036.rc2170543705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414036#discussion_r2173942758
X-GitHub-Login: uninsane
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

> Is stdenv.buildPlatform != stdenv.targetPlatform the way to go?

conceptually, yes, but technically the way to achieve that is by writing `!(lib.systems.equals stdenv.buildPlatform stdenv.targetPlatform)` for reasons described [here](https://github.com/NixOS/nixpkgs/blob/master/lib/systems/default.nix#L44).
