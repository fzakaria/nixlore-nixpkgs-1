From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.cli.escapeShellArg{,s}: Only escape when necessary
Date: Fri, 16 Aug 2024 02:35:01 +0000
Message-ID: <333744.rc1719217855@nixpkgs.nixlore.dev>
In-Reply-To: <333744.rc1719216358@nixpkgs.nixlore.dev>
References: <333744@nixpkgs.nixlore.dev> <333744.rc1719216358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333744#discussion_r1719217855
X-GitHub-Login: emilazy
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

Good catch. We need `+` here (and a test case that exercises the empty string). That probably would have broken something…
