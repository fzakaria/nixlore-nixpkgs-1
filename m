From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpkgs-manual: Document `runCommandWith`, refactor `runCommand{,CC,Local}`
Date: Fri, 09 Aug 2024 11:21:19 +0000
Message-ID: <333262.rc1711286546@nixpkgs.nixlore.dev>
In-Reply-To: <333262.rc1710323606@nixpkgs.nixlore.dev>
References: <333262@nixpkgs.nixlore.dev> <333262.rc1710323606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333262#discussion_r1711286546
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -24,11 +41,44 @@ By default `runCommand` runs in a stdenv with no compiler environment, whereas [
> [...]
> +
> +
> +## `runCommand` and `runCommandCC` {#trivial-builder-runCommand}
> +
> +`runCommand :: String -> AttrSet -> String -> Derivation`
> +`runCommandCC :: String -> AttrSet -> String -> Derivation`
> +
> +`runCommand name derivationArgs buildCommand` is a derivation which runs the specified `buildCommand`

Don't look at other `pkgs.*` function documentation in the manual. We are currently refactoring a lot of things.
I think having all those function reference runCommandWith is important.

But these function have differences in their arguments. Which we should properly document using the conventions:

```
#### inputs

arg
: definition
....
```

You should follow this guide: (starting at: "When documenting functions ...")
https://github.com/NixOS/nixpkgs/blob/667f3a73f7ed070b570c03d63275acc301e7de54/doc/README.md#documentation-conventions

All functions that you encountered and that dont follow those conventions yet should be/will be refactored.
