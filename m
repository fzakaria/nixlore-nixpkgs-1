From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: elaborate properly with non-matching system / config / parsed args
Date: Fri, 29 Nov 2024 18:43:41 +0000
Message-ID: <351608.rc1863852153@nixpkgs.nixlore.dev>
In-Reply-To: <351608.rc1863837986@nixpkgs.nixlore.dev>
References: <351608@nixpkgs.nixlore.dev> <351608.rc1863837986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351608#discussion_r1863852153
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -55,24 +55,34 @@ let
> [...]
>      final = {
>        # Prefer to parse `config` as it is strictly more informative.
> -      parsed = parse.mkSystemFromString (if args ? config then args.config else args.system);
> -      # Either of these can be losslessly-extracted from `parsed` iff parsing succeeds.
> +      parsed = parse.mkSystemFromString (args.config or allArgs.system);
> +      # This can be losslessly-extracted from `parsed` iff parsing succeeds.
>        system = parse.doubleFromSystem final.parsed;
> +      # TODO: This currently can't be losslessly-extracted from `parsed`, for example

This came from this discussion: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1617812745

Not sure which of Adam Joseph's PRs was meant there, but could be #249090?
