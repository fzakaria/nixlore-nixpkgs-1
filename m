From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: `modules.sh` should check JSON output for predictability
Date: Tue, 19 Dec 2023 01:48:05 +0000
Message-ID: <275264.rc1430816435@nixpkgs.nixlore.dev>
In-Reply-To: <275264.patch.fa9727cf1e49@nixpkgs.nixlore.dev>
References: <275264@nixpkgs.nixlore.dev> <275264.patch.fa9727cf1e49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275264#discussion_r1430816435
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -366,19 +366,19 @@ checkConfigError 'The option .* has conflicting definitions' config.value ./type
> [...]
> -checkConfigOutput '^/$' config.value.path ./types-anything/equal-atoms.nix
> +checkConfigOutput '^"/[^"]+"$' config.value.path ./types-anything/equal-atoms.nix
>  checkConfigOutput '^null$' config.value.null ./types-anything/equal-atoms.nix
>  checkConfigOutput '^0.1$' config.value.float ./types-anything/equal-atoms.nix
>  # Functions can't be merged together
>  checkConfigError "The option .value.multiple-lambdas.<function body>. has conflicting option types" config.applied.multiple-lambdas ./types-anything/functions.nix
> -checkConfigOutput '^<LAMBDA>$' config.value.single-lambda ./types-anything/functions.nix
> +checkConfigError 'cannot convert a function to JSON' config.value.single-lambda ./types-anything/functions.nix

This is a similarly non-robust against future changes.

Instead you could declare another option in `types-anything/functions.nix` like this:

```nix
  options.valueIsFunction = lib.mkOption {
    default = lib.mapAttrs (name: lib.isFunction) config.value;
  };
```

Then you can do this here:
```
checkConfigOutput '^true$' config.valueIsFunction.single-lambda ./types-anything/functions.nix
```


(kind of related to https://github.com/NixOS/nixpkgs/pull/266105 btw)
