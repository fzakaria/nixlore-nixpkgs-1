From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: `modules.sh` should check JSON output for predictability
Date: Tue, 19 Dec 2023 01:51:42 +0000
Message-ID: <275264.rc1430818015@nixpkgs.nixlore.dev>
In-Reply-To: <275264.patch.fa9727cf1e49@nixpkgs.nixlore.dev>
References: <275264@nixpkgs.nixlore.dev> <275264.patch.fa9727cf1e49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275264#discussion_r1430818015
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -398,16 +398,16 @@ checkConfigOutput '^"a b y z"$' config.resultFooBar ./declare-variants.nix ./def
> [...]
> +checkConfigOutput "{}" config.submodule.a ./emptyValues.nix
>  # These types don't have empty values
>  checkConfigError 'The option .int.a. is used but not defined' config.int.a ./emptyValues.nix
>  checkConfigError 'The option .nonEmptyList.a. is used but not defined' config.nonEmptyList.a ./emptyValues.nix
> 
>  ## types.raw
> -checkConfigOutput "{ foo = `; }" config.unprocessedNesting ./raw.nix
> +checkConfigError "cannot convert a thunk to JSON" config.unprocessedNesting ./raw.nix

Same here, you can add this to `raw.nix`:

```nix
{ lib, config, ... }:
{
  # ...
  options.unprocessedNestingEvaluates = lib.mkOption {
    default = builtins.tryEval config.unprocessedNesting;
  };
  # ...
}
```

Then do this here:

```
checkConfigOutput '^true$' config.unprocessedNestingEvaluates.success ./raw.nix
```
