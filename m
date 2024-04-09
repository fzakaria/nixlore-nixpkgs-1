From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add beforeApply option attribute
Date: Tue, 09 Apr 2024 22:03:54 +0000
Message-ID: <302905.rc1558349626@nixpkgs.nixlore.dev>
In-Reply-To: <302905.patch.d8616a1f44ae@nixpkgs.nixlore.dev>
References: <302905@nixpkgs.nixlore.dev> <302905.patch.d8616a1f44ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302905#discussion_r1558349626
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -807,6 +807,9 @@ let
>  
>      in warnDeprecation opt //
>        { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
> +        # The merged value before applying the options `apply` function to it.
> +        # In general though, `apply` should not be used, it's an anti-pattern.
> +        beforeApply = res.mergedValue;

Another angle is the current impossibility of using https://github.com/NixOS/nixpkgs/pull/257511 to simplify `submodule`. This can't currently be done, in large part because submodules have *two* values:
- the value also known as `config`
- the value with `_type = "configuration"`, aka the `evalModules` result, _containing `config`_, as well as `options` and other "meta" or "out of band" things.

What if `opt.beforeApply` was already thing, `submodule` returned the `_type = "configuration"`, and by convention, each submodule-typed option had `apply = x: x.config` or `apply = x: removeAttrs ["_module"] x.config`?
While that would be a little cumbersome to write, especially for more complicated hierarchies with multiple submodule/attrsOf nestings, it would be more capable, more efficient (fewer `removeAttrs` calls that copy almost everything), and possible to orthogonalize `submodule` into individually usable types, such as more or less attempted in https://github.com/NixOS/nixpkgs/pull/257511.
