From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add beforeApply option attribute
Date: Tue, 09 Apr 2024 21:52:43 +0000
Message-ID: <302905.rc1558340087@nixpkgs.nixlore.dev>
In-Reply-To: <302905.patch.d8616a1f44ae@nixpkgs.nixlore.dev>
References: <302905@nixpkgs.nixlore.dev> <302905.patch.d8616a1f44ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302905#discussion_r1558340087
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

This adds the cost of a whole attribute to every option, but delivers almost no value in almost all cases.
Also it doesn't fully solve the problem. What if `opt.beforeApply` is wrong, and a non-trivial number of modules relies on `opt.beforeApply`? `mkOption { modifyBeforeApply = f; }`? `opt.beforeModifyApply`?

I think at some point we just have to admit that modules aren't fit for certain options or option trees anymore.
What if instead of an option tree or `submodule`, we could have a `types.adapter`, which transforms all definitions arbitrarily, transforms the returned `config` and `options` arbitrarily, and can be implemented in whichever way the use case demands?
That way we don't have to further bloat the module system with mostly unnecessary attributes, and actually do a better job at being compatible.
