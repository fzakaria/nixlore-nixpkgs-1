From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Tue, 21 Oct 2025 07:43:12 +0000
Message-ID: <404233.rc2447071357@nixpkgs.nixlore.dev>
In-Reply-To: <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2447071357
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -111,38 +114,219 @@ rec {
> [...]
> +
> +        in
> +        builtins.concatLists (lib.mapAttrsToList render options)
> +      );
>  
> -      mkBool ? k: v: lib.optional v (mkOptionName k),
> +  /**
> +    Similar to `toCommandLineGNU`, with the exception that this returns a string of shell-escaped arguments instead of a list.

Personally think it’s annoying when a docstring makes you chase down another function.
Suggestion: repeat high-level description, add reference to `toCommandLine`

Something like

```
/**
  Converts the given attributes into a single shell-escaped command-line string.
  Similar to `toCommandLine`, but returns a single escaped string instead of an array of arguments.
  For further reference see: [`lib.cli.toCommandLine`](#function-library-lib.cli.toCommandLine) 
 */
```

First sentence describes the function behavior.
Second sentence refers to `toCommandLine` for details about `options` / `attrs`
