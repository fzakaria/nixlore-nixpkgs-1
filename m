From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Improve lazyAttrsOf, attrsWith/lazy
Date: Fri, 23 May 2025 16:07:43 +0000
Message-ID: <410113.rc2104918455@nixpkgs.nixlore.dev>
In-Reply-To: <410113.rc2104617091@nixpkgs.nixlore.dev>
References: <410113@nixpkgs.nixlore.dev> <410113.rc2104617091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410113#discussion_r2104918455
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -400,44 +400,55 @@ Composed types are types that take a type as parameter. `listOf
> [...]
>      `lazy`
> -    : Determines whether the attribute set is lazily evaluated. See: `types.lazyAttrsOf`
> +    : Determines whether the set of attribute names is evaluated before or after evaluating any attribute values.
> +
> +      `lazy = true` is a preferable choice in principle, but requires extra effort if the option value is used in aggregate (e.g. `attrNames` or `toJSON`).
> +
> +      When `lazy`, the attribute names are determined by looking at the definitions without evaluating them.
> +      If only a `mkIf false` occurs in an attribute, this may result in an error when the attribute value is accessed.

>  Technically this should be "if all definitions are mkIf false", but that's overly mechanistic IMO.

May be just me, but it gets across the idea rather clearly.

```suggestion
      If all definitions in the attribute are `mkIf false ...`, this may result in an error when the attribute value is accessed.
```

(the ... is optional, but indicates there's some actual value behind the mkIf implied)
