From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Fri, 30 May 2025 16:16:12 +0000
Message-ID: <404233.rc2116209716@nixpkgs.nixlore.dev>
In-Reply-To: <404233.rc2114694155@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.rc2114694155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2116209716
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -145,4 +146,108 @@ rec {
> [...]
> +    # Examples
> +    :::{.example}
> +    ## `lib.cli.toCommandLine` usage example
> +
> +    ```nix
> +    lib.cli.toCommandLine lib.cli.gnuOptionFormat {
> +      v = true;
> +      verbose = [true true false null];

> what happens if `skipBool = false` and `verbose = false`. is it `--verbose=false`?

Yes.

Anyway, I agree with your point about the lack of a need for something like `skipNull`, but I will keep the current naming for `skipBool`, because it affects both `true` and `false`.
