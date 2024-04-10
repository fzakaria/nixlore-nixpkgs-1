From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add beforeApply option attribute
Date: Wed, 10 Apr 2024 00:23:56 +0000
Message-ID: <302905.rc1558519358@nixpkgs.nixlore.dev>
In-Reply-To: <302905.rc1558349626@nixpkgs.nixlore.dev>
References: <302905@nixpkgs.nixlore.dev> <302905.rc1558349626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302905#discussion_r1558519358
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

Sounds interesting, though I don't think having `beforeApply` would be blocking that.

Once we deprecate `apply` entirely, `beforeApply` will vanish too :)
