From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.cli.escapeShellArg{,s}: Only escape when necessary
Date: Fri, 16 Aug 2024 02:32:06 +0000
Message-ID: <333744.rc1719216358@nixpkgs.nixlore.dev>
In-Reply-To: <333744.patch.f9f41ceaeaef@nixpkgs.nixlore.dev>
References: <333744@nixpkgs.nixlore.dev> <333744.patch.f9f41ceaeaef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333744#discussion_r1719216358
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1051,10 +1052,17 @@ rec {
> [...]
>      :::
>    */
> -  escapeShellArg = arg: "'${replaceStrings ["'"] ["'\\''"] (toString arg)}'";
> +  escapeShellArg = arg:
> +    let
> +      string = toString arg;
> +    in
> +      if match "[[:alnum:],._+:@%/-]*" string == null

I'm on my phone right now so I can't check, but how does `*` here work? Would is not also match zero instances of those chars?
