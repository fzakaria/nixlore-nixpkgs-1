From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Improve lazyAttrsOf, attrsWith/lazy
Date: Fri, 23 May 2025 13:38:27 +0000
Message-ID: <410113.rc2104618243@nixpkgs.nixlore.dev>
In-Reply-To: <410113@nixpkgs.nixlore.dev>
References: <410113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410113#discussion_r2104618243
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -400,44 +400,55 @@ Composed types are types that take a type as parameter. `listOf
> [...]
>  
>      `lazy`
> -    : Determines whether the attribute set is lazily evaluated. See: `types.lazyAttrsOf`
> +    : Determines whether the set of attribute names is evaluated before or after evaluating any attribute values.
> +
> +      `lazy = true` is a preferable choice in principle, but requires extra effort if the option value is used in aggregate (e.g. `attrNames` or `toJSON`).
> +
> +      When `lazy`, the attribute names are determined by looking at the definitions without evaluating them.

```suggestion
      When `lazy` is `true`, the attribute names are determined by looking at the definitions without evaluating them.
```

(optional) I agree with the shorthand, but it's arguably easier to read for beginners if we have the same structure everywhere.
