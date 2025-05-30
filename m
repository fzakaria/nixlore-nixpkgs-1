From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Fri, 30 May 2025 11:17:31 +0000
Message-ID: <404233.rc2115719695@nixpkgs.nixlore.dev>
In-Reply-To: <404233.rc2114694155@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.rc2114694155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2115719695
X-GitHub-Login: gabyx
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


question: 
what happens if skipBool = false and `verbose = false`. is it `--verbose=false` ?.

Semantically: `null` means not set, right?. So I would always ignore that option: `ignoreNull = true` by default, not even sure it needs a setting, cause whats the point? 
I see the following destinct behavior:

- skipFalse (default true): no argument is generated if `false`

- mapNullToFalse (default true)
  any null is a false...

all nulls are ignored by default (nothing gets generated)
The names above IMO are less confusing? 


It definitely needs some more tests on that. 

what do you think
