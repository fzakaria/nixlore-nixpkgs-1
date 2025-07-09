From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: fix cross build
Date: Wed, 09 Jul 2025 12:17:28 +0000
Message-ID: <414036.rc2194875515@nixpkgs.nixlore.dev>
In-Reply-To: <414036.rc2170543705@nixpkgs.nixlore.dev>
References: <414036@nixpkgs.nixlore.dev> <414036.rc2170543705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414036#discussion_r2194875515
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

The recursion persists, both with `bash` and `bashNonInteractive`. Any other idea?
