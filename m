From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Wed, 06 Aug 2025 14:54:59 +0000
Message-ID: <405317.rc2257470324@nixpkgs.nixlore.dev>
In-Reply-To: <405317.rc2247719158@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.rc2247719158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2257470324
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

The old impl for `mkAliasAndWrapDefsWithPriority` is:

```nix
# Similar to mkAliasAndWrapDefinitions but copies over the priority from the
# option as well.
#
# If a priority is not set, it assumes a priority of defaultOverridePriority.
mkAliasAndWrapDefsWithPriority =
  wrap: option:
  let
    prio = option.highestPrio or defaultOverridePriority;
    defsWithPrio = map (mkOverride prio) option.definitions;
  in
  mkAliasIfDef option (wrap (mkMerge defsWithPrio));
```

I tried to generalise it without changing its behaviour.

---

IIUC, priority wrappers for individual attributes _of_ an option's value are preserved within the definition, so handled later. So the priority we're dealing with here is only the option's main priority; the one that becomes `highestPrio`.

I agree how this interacts with a wrapper may not be ideal, however I suspect changing it may break things. Custom wrappers may be assuming that the priority is already wrapped? Or some wrappers may be pushing the aliased definitions down into a submodule's sub-option?

---

Alternatively, would it make more sense not to offer a `wrap` argument at all? `mkAliasAndWrapDefsWithPriority` and `doRename` would have to do wrapping themselves, but at least the new general-use function isn't promoting its use.

I.e. drop `wrap` (`wrapper`) entirely from `mkAliasDefinitionsWith`.
