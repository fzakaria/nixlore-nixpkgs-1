From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Thu, 19 Jun 2025 21:14:07 +0000
Message-ID: <391544.rc2157666408@nixpkgs.nixlore.dev>
In-Reply-To: <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2157666408
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1387,17 +1418,48 @@ let
> [...]
> +                    t2CheckedAndMerged
> +                  else
> +                    rec {
> +                      valueMeta = {
> +                        inherit headError;
> +                      };
> +                      headError = "The option `${showOption loc}` is neither a value of type `${t1.description}` nor `${t2.description}`, Definition values: ${showDefs defs}";
> +                      value = null;

```suggestion
                      value = abort "(t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that consumes a module system type.";
```

Accidentally using `value` would be trouble.
I don't know if this is how we want to do it. Alternatively, we could just throw `headError.message` here.

Or maybe it's wrong to have all this logic run before we return the `{ headError; value; valueMeta; }` attrset. It may be lazier to have `v2 = { loc, defs }:  let ... in { headError = ...; value = ...; valueMeta; }`
