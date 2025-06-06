From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Fri, 06 Jun 2025 15:29:26 +0000
Message-ID: <391544.rc2132408591@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2118091782@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2118091782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2132408591
X-GitHub-Login: hsjobeki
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

This comes at a slight performance cost. (Because the string needs `type.description`) If possible i would delay improving the string templating into a future PR, because people tend to do `addCheck` sometimes with a modified description i.e. `nonEmptyListOf`. Applying the `description` using the `rec` keyword wouldn't update the description in the error message, because we use `rec` quite often for types, for performance reasons.
