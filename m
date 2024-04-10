From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add beforeApply option attribute
Date: Wed, 10 Apr 2024 00:20:45 +0000
Message-ID: <302905.rc1558515576@nixpkgs.nixlore.dev>
In-Reply-To: <302905.rc1558340087@nixpkgs.nixlore.dev>
References: <302905@nixpkgs.nixlore.dev> <302905.rc1558340087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302905#discussion_r1558515576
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

> What if `opt.beforeApply` is wrong

Not sure what you mean by that?

> and a non-trivial number of modules relies on opt.beforeApply

It only makes sense to rely on `beforeApply` if the option has an `apply`, otherwise it's the same as the options `value`. And `apply` is being discouraged already, you won't find much new uses. The main use case here really is just allowing certain reasonable configs for older options that already use `apply` and can't be migrated away from easily.

I agree that it's a high cost to pay for very little value though..
