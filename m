From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Tue, 21 Oct 2025 17:35:33 +0000
Message-ID: <404233.rc2449163338@nixpkgs.nixlore.dev>
In-Reply-To: <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2449163338
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -145,4 +148,186 @@ rec {
> [...]
> +      isLong ? optionName: lib.stringLength optionName > 1,
> +      explicitBool ? false,
> +      formatArg ? lib.generators.mkValueStringDefault { },
> +    }:
> +    let
> +      optionFormat = optionName: {
> +        option = if isLong optionName then "--${optionName}" else "-${optionName}";
> +        sep = if isLong optionName then "=" else "";

What about using `lib.optionalString`:

```suggestion
        sep = lib.optionalString (isLong optionName) "=";
```
