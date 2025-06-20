From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Fri, 20 Jun 2025 13:02:51 +0000
Message-ID: <391544.rc2158916447@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2118091782@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2118091782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2158916447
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

Wrapping the error in `{ message = ...; }` should not affect normal evaluation by much.
- We can disregard the case where the error is fatal, because that only happens once.
- We can also disregard the cases where no error occurs, because the `null == null` comparison will be the same regardless of error representation.
- So the only cases that matter are `either` and `coercedTo` (off the top of my head). These involve recovering from the error, and they don't need the message for that. Returning a singleton attrset + thunk for that may be faster than assembling the whole string, or slower when the string is just a string literal, which evaluates immediately to the `Value` stored for it in the Nix AST.
Since most `headError` definitions seems to come from `checkDefsForError`, which calls `showDefs`, I expect the singleton attrset + thunk to perform better.
This seems to be consistent with @hsjobeki's measurement, showing a decrease in calls (and some other numbers that are probably downstream of the calls that have become lazy).

Also the attrset could be extended in a future version of the module system if we have a need.
