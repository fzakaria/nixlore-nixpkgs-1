From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Tue, 21 Oct 2025 17:47:59 +0000
Message-ID: <404233.rc2449196437@nixpkgs.nixlore.dev>
In-Reply-To: <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2449196437
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -111,38 +116,224 @@ rec {
> [...]
> +        {
> +          option,
> +          sep,
> +          explicitBool,
> +          formatArg ? lib.generators.mkValueStringDefault { },
> +        }:
> +        k: v:
> +        if v == null || v == false && !explicitBool then

Since the `||` and `&&` precedence is sometimes confusing, it might be better to explicitly group:

```suggestion
        if v == null || (v == false && !explicitBool) then
```

For better branch predictions, the semi-constant `explicitBool` expression should be checked before the ever-changing `v` value:

```suggestion
        if v == null || (!explicitBool && v == false) then
```

Unsure how much, if at all, this improves performance in a lazy language. Either way, this IMHO also reads nicer.
