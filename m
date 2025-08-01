From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Fri, 01 Aug 2025 10:59:12 +0000
Message-ID: <405317.rc2247691070@nixpkgs.nixlore.dev>
In-Reply-To: <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2247691070
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1424,20 +1424,118 @@ let
> [...]
> +    # Inputs
> +
> +    `config` (AttrSet)
> +
> +    : `wrapper` (AttrSet -> Any)
> +
> +      : A function to wrap the final `mkMerge` definition
> +        (e.g. `setAttrByPath [ "foo" "bar" ]`) (default `lib.id`)

Calling the `mkMerge` result an `AttrSet` doesn't do it justice. OTOH should users have to know?

```suggestion
    : `wrap` (Any -> Any)

      : A function to wrap the final `mkMerge` definition
        (e.g. `setAttrByPath [ "foo" "bar" ]`) (default `lib.id`)
        
        The argument is a property, a `mkMerge` result, but is normally treated as a black box.
```
