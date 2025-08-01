From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Fri, 01 Aug 2025 10:43:50 +0000
Message-ID: <405317.rc2247650438@nixpkgs.nixlore.dev>
In-Reply-To: <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2247650438
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1424,20 +1424,118 @@ let
> [...]
>    # mkDefault properties of the previous option.
>    #
> -  mkAliasDefinitions = mkAliasAndWrapDefinitions id;
> -  mkAliasAndWrapDefinitions = wrap: option: mkAliasIfDef option (wrap (mkMerge option.definitions));
> +  mkAliasDefinitions = mkAliasDefinitionsWith {
> +    withPriority = false;
> +    # Set `withLocation = false` to preserve existing behaviour. TODO: Should it be true?
> +    withLocation = false;

How about

```suggestion
    keepPriority = false;
    # Set `withLocation = false` to preserve existing behaviour. TODO: Should it be true?
    keepLocation = false;
```

- More informative
- We already said `With`
