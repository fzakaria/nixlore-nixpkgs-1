From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: no dynamic way without enableShared
Date: Mon, 26 Feb 2024 11:44:40 +0000
Message-ID: <288103.rc1502484701@nixpkgs.nixlore.dev>
In-Reply-To: <288103.rc1502433255@nixpkgs.nixlore.dev>
References: <288103@nixpkgs.nixlore.dev> <288103.rc1502433255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288103#discussion_r1502484701
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -99,11 +99,14 @@ let
> [...]
> +    GhcLibWays += p
> +  '' + lib.optionalString enableShared ''
> +    GhcLibWays += dyn
>    '' + lib.optionalString (targetPlatform != hostPlatform) ''
>      Stage1Only = ${if targetPlatform.system == hostPlatform.system then "NO" else "YES"}
>      CrossCompilePrefix = ${targetPrefix}
> -  '' + lib.optionalString (!enableProfiledLibs) ''
> -    GhcLibWays = "v dyn"

I confirmed that the code for `config.mk.in` looks the same way in 8.10.7, the oldest we have here:

https://gitlab.haskell.org/ghc/ghc/-/blob/ghc-8.10.7-release/mk/config.mk.in?ref_type=tags#L250-264

Thus, we can safely assume that it looks the same for all versions inbetween, too.

Still running the test build.
