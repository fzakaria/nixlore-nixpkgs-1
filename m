From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Thu, 29 May 2025 21:37:48 +0000
Message-ID: <404233.rc2114788373@nixpkgs.nixlore.dev>
In-Reply-To: <404233.rc2114694155@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.rc2114694155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2114788373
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

`false` and `null` will simply be skipped (at least in the GNU option format), so this particular line would output `--verbose --verbose`. That actually reminds me, maybe it makes sense to add `skipNull` as a toggle in the option format, similar to the `skipBool` argument that already exists.
