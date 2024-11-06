From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Don't read swap files during evaluation
Date: Wed, 06 Nov 2024 12:37:18 +0000
Message-ID: <352252.rc1830950364@nixpkgs.nixlore.dev>
In-Reply-To: <352252.patch.d0b61ff1de03@nixpkgs.nixlore.dev>
References: <352252@nixpkgs.nixlore.dev> <352252.patch.d0b61ff1de03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352252#discussion_r1830950364
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1029,8 +1029,26 @@ rec {
>          getSubOptions = finalType.getSubOptions;
>          getSubModules = finalType.getSubModules;
>          substSubModules = m: coercedTo coercedType coerceFunc (finalType.substSubModules m);
> -        typeMerge = t: null;
> -        functor = (defaultFunctor name) // { wrapped = finalType; };
> +        typeMerge = f':
> +          let coercedType' = coercedType.typeMerge (f'.coercedType).functor;

This should probably merge with `either` instead of a `typeMerge`, and support multiple coercion functions that way.

(not the original goal of this PR at all though...)
