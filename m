From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Wed, 15 Oct 2025 23:07:01 +0000
Message-ID: <404233.rc2434174955@nixpkgs.nixlore.dev>
In-Reply-To: <404233.rc2431001056@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.rc2431001056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2434174955
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -111,38 +114,139 @@ rec {
> [...]
> +
> +  gnuOptionFormat =
> +    optionName:
> +    let
> +      shortFormat = {
> +        option = "-${optionName}";
> +        sep = "";
> +        skipBool = true;

Since the option format is a function, finding the right solution to this is not necessarily straightforward.

I think `optionName: (lib.cli.gnuOptionFormat optionName) // { ... }` being clunky is a *feature*, because users of `toCommandLine` should, if the program they're using doesn't support regular GNU-style option parsing, just explicitly write the option format from scratch, which is usually just about 4 lines of code, because it would encourage them to put some amount of thought into the nuances that a particular argument parser may have, since the behaviors of many homegrown ones are all over the place.

We could alternatively avoid the option format being a function by special-casing the concept of long and short options and using the following structure instead:

```nix
toCommandLine = {
  shortSep ? "",
  longSep ? "=",
  ...
}: ...;
```

but this looks really ugly to me, and I think it's more elegant if the option format is a function, in which case it can return whatever it needs to, depending on the option name being passed.

I think the best solution is to leave the current implementation as is and write convenience wrappers like `toCommandLineGNU` and `toCommandLineShellGNU`, which would cover a large part of `toCommandLine(Shell)`'s use case and leave an easy way to customize its behavior via the regular `toCommandLine(Shell)`.
