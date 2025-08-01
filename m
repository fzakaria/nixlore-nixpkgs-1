From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Fri, 01 Aug 2025 11:16:14 +0000
Message-ID: <405317.rc2247719158@nixpkgs.nixlore.dev>
In-Reply-To: <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2247719158
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1424,20 +1424,118 @@ let
> [...]
> +      defs =
> +        if withLocation then
> +          map (def: mkDefinition (def // { value = wrapPrio def.value; })) option.definitionsWithLocations
> +        else
> +          map wrapPrio option.definitions;
>      in
> -    mkAliasIfDef option (wrap (mkMerge defsWithPrio));
> +    mkAliasIfDef option (wrapper (mkMerge defs));

Wrapping seems incompatible with `keepPriority`, as the priority is applied to the individual definitions inside, whereas the `foo` and `bar` attributes do not get this treatment.
Maybe the `wrapPrio` should be applied after `wrapper`, and then `pushDownProperties` will(?) take care of the individual pieces.
