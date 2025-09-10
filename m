From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Wed, 10 Sep 2025 14:26:48 +0000
Message-ID: <405317.rc2336960536@nixpkgs.nixlore.dev>
In-Reply-To: <405317.rc2247719158@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.rc2247719158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2336960536
X-GitHub-Login: MattSturgeon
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

On reflection, I don't think we can drop `wrap` from this function or move it to a private/internal function without making the interface & implementation very clunky.

Since this is already a semi-internal function, would it be acceptable to remove `wrap` from the function-docs and add a comment explaining it exists for internal/compatibility reasons?
