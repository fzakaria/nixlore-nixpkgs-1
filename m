From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Improve lazyAttrsOf, attrsWith/lazy
Date: Fri, 23 May 2025 13:44:44 +0000
Message-ID: <410113.rc2104629675@nixpkgs.nixlore.dev>
In-Reply-To: <410113@nixpkgs.nixlore.dev>
References: <410113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410113#discussion_r2104629675
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -400,44 +400,55 @@ Composed types are types that take a type as parameter. `listOf
> [...]
> +        - performance is worse, if any of the values are expensive to evaluate
> +
> +      **Recommendation**
> +
> +      If the attribute set is used _in aggregate_ (e.g. `attrNames`, `toJSON`), use the default `lazy = false;` option, so that `mkIf` conditions are evaluated *before* the attribute names are returned.
> +
> +      If the attribute set is used _individually_ (e.g. `config.foo`), use `lazy = true;` so that `mkIf` conditions are evaluated *after* the attribute names are returned.
> +      This will result in a more robust and efficient evaluation, as the attribute values are not evaluated until it is needed.

```suggestion
      This will be more robust and efficient, as the attribute values are not computed until it is needed.
```

Although it's not clear to me how exactly this is more robust.
