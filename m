From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Wed, 22 Oct 2025 14:38:23 +0000
Message-ID: <404233.rc2452335789@nixpkgs.nixlore.dev>
In-Reply-To: <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2452335789
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -111,38 +116,224 @@ rec {
> [...]
>    toGNUCommandLine =
> -    {
> -      mkOptionName ? k: if builtins.stringLength k == 1 then "-${k}" else "--${k}",
> +    lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511)
> +      "lib.cli.toGNUCommandLine is deprecated, please use lib.cli.toCommandLine or lib.cli.toCommandLineShellGNU instead."
> +      (
> +        {
> +          mkOptionName ? k: if builtins.stringLength k == 1 then "-${k}" else "--${k}",

Reading through the code, i noticed:

```suggestion
          mkOptionName ? key: if builtins.stringLength key == 1 then "-${key}" else "--${key}",
```

I think we don't have style rules - ideally automatic linting - for single letter variables, might make code harder to read.

This is probably a nit :)
