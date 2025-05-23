From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Improve lazyAttrsOf, attrsWith/lazy
Date: Fri, 23 May 2025 13:41:50 +0000
Message-ID: <410113.rc2104624323@nixpkgs.nixlore.dev>
In-Reply-To: <410113@nixpkgs.nixlore.dev>
References: <410113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410113#discussion_r2104624323
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -400,44 +400,55 @@ Composed types are types that take a type as parameter. `listOf
> [...]
>      `elemType` (Required)
>      : Specifies the type of the values contained in the attribute set.
>  
>      `lazy`
> -    : Determines whether the attribute set is lazily evaluated. See: `types.lazyAttrsOf`
> +    : Determines whether the set of attribute names is evaluated before or after evaluating any attribute values.
> +
> +      `lazy = true` is a preferable choice in principle, but requires extra effort if the option value is used in aggregate (e.g. `attrNames` or `toJSON`).

```suggestion
```

Since you're adding a trade-off/recommendation at the end, no need to duplicate it. Putting the conclusion up front is also more than slightly confusing because it's unclear why it's preferrable. At the very least I'd rather have it say

```suggestion

      `lazy = true` is a preferable choice in principle, but requires extra effort if the option value is used as a whole (e.g. `attrNames` or `toJSON`).
```

because it's not clear at this point what you may mean by "in aggregate" -- that only gets somewhat transparent by mentioning those details about mutual access etc.
