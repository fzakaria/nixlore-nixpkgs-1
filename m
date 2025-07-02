From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: fix cross build
Date: Wed, 02 Jul 2025 07:31:52 +0000
Message-ID: <414036.rc2179337274@nixpkgs.nixlore.dev>
In-Reply-To: <414036.rc2170543705@nixpkgs.nixlore.dev>
References: <414036@nixpkgs.nixlore.dev> <414036.rc2170543705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414036#discussion_r2179337274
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

oh, sorry that should be `stdenv.hostPlatform` -- not `stdenv.targetPlatform`
