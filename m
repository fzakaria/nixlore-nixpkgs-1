From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Tue, 21 Oct 2025 17:53:32 +0000
Message-ID: <404233.rc2449214909@nixpkgs.nixlore.dev>
In-Reply-To: <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2449214909
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -111,38 +116,224 @@ rec {
> [...]
> +          sep,
> +          explicitBool,
> +          formatArg ? lib.generators.mkValueStringDefault { },
> +        }:
> +        k: v:
> +        if v == null || v == false && !explicitBool then
> +          [ ]
> +        else if v == true && !explicitBool then

Check the `explicitBool` expression first, as motivated in the previous comment:

```suggestion
        else if !explicitBool && v == true then
```
