From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add beforeApply option attribute
Date: Wed, 10 Apr 2024 10:15:50 +0000
Message-ID: <302905.rc1559194439@nixpkgs.nixlore.dev>
In-Reply-To: <302905.rc1558340087@nixpkgs.nixlore.dev>
References: <302905@nixpkgs.nixlore.dev> <302905.rc1558340087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302905#discussion_r1559194439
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

> > What if `opt.beforeApply` is wrong
> 
> Not sure what you mean by that?

This time `opt.value` is wrong. Next time `opt.beforeApply` is wrong. Why would this sequence stop?



> And `apply` is being discouraged already, you won't find much new uses.

I'm not convinced of that.
