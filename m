From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sat, 31 May 2025 17:30:43 +0000
Message-ID: <391544.rc2118091782@nixpkgs.nixlore.dev>
In-Reply-To: <391544.patch.bb0bd3d41349@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.patch.bb0bd3d41349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2118091782
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1130,7 +1131,14 @@ let
> [...]
>      mergedValue =
>        if isDefined then
> -        if all (def: type.check def.value) defsFinal then
> +        if type.merge ? v2 then
> +          # check and merge share the same closure
> +          # .headError is either non-present null or an error describing string
> +          if checkedAndMerged.headError or null != null then
> +            throw "A definition for option `${showOption loc}' is not of type `${type.description}'. TypeError: ${checkedAndMerged.headError}"

I'm not sure if this should add any context at all. What gave it away is that this code isn't about a particular definition. Maybe that should all be done by the implementation of `headError`.

Also considering that `either` may use this, we'll want to avoid having to compute the whole message.
```suggestion
            throw checkedAndMerged.headError.message
```
