From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/types: types deprecate functor.wrapped in favor of functor.payload.elemType for trivial cases
Date: Mon, 17 Feb 2025 14:16:35 +0000
Message-ID: <375084.rc1958313648@nixpkgs.nixlore.dev>
In-Reply-To: <375084.patch.4f123107b47e@nixpkgs.nixlore.dev>
References: <375084@nixpkgs.nixlore.dev> <375084.patch.4f123107b47e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375084#discussion_r1958313648
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1116,7 +1122,9 @@ rec {
>          getSubModules = finalType.getSubModules;
>          substSubModules = m: coercedTo coercedType coerceFunc (finalType.substSubModules m);
>          typeMerge = t: null;
> -        functor = (defaultFunctor name) // { wrapped = finalType; };
> +        functor = elemTypeFunctor name { elemType = finalType; } // {

```suggestion
        # TODO: Refactor this, we don't actually need anything from elemTypeFunctor here other than the wrappedDeprecationMessage.
        functor = elemTypeFunctor name { elemType = finalType; } // {
```
