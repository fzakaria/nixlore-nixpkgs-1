From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add beforeApply option attribute
Date: Mon, 15 Apr 2024 15:23:47 +0000
Message-ID: <302905.rc1565977143@nixpkgs.nixlore.dev>
In-Reply-To: <302905.rc1558340087@nixpkgs.nixlore.dev>
References: <302905@nixpkgs.nixlore.dev> <302905.rc1558340087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302905#discussion_r1565977143
X-GitHub-Login: infinisil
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

`opt.value` is "wrong" this time because `apply` exists, so we need `beforeApply`. The sequence stops here because we don't have a "pre-apply" step. After the values get merged, it gets passed to `apply` directly.

> I'm not convinced of that.

At least I'm heavily discouraging `apply` whenever I see it :)
