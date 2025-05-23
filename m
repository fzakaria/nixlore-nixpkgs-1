From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Improve lazyAttrsOf, attrsWith/lazy
Date: Fri, 23 May 2025 17:23:16 +0000
Message-ID: <410113.rc2105086571@nixpkgs.nixlore.dev>
In-Reply-To: <410113@nixpkgs.nixlore.dev>
References: <410113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410113#discussion_r2105086571
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -400,44 +400,100 @@ Composed types are types that take a type as parameter. `listOf
> [...]
> +        - performance is worse, if any of the values are expensive to evaluate
> +
> +      **Recommendation**
> +
> +      If the attribute set is used _in aggregate_ (e.g. `attrNames`, `toJSON`), use the default `lazy = false;`, so that `mkIf` conditions are evaluated *before* the attribute names are returned.
> +
> +      If the attribute set is used _individually_ (e.g. `config.foo`), use `lazy = true;` so that `mkIf` conditions are evaluated *after* the attribute names are returned.
> +      This will be more robust and efficient, as the attribute values are not computed until it is needed.

I'm not sure whether we absolutely need to point out it's a recommendation, because there's little opinion involved. It's just a fact that these are reasonable things to do. Another issue is that it's not clear who's recommending and why. Also a bold-print phrase in a paragraph is just not the right document structure. So if you insist it's a recommendation, how about:

```suggestion
      Maintainers of this code recommend:
      - If the attribute set is used _in aggregate_ (e.g. `attrNames`, `toJSON`), use the default `lazy = false;`, so that `mkIf` conditions are evaluated *before* the attribute names are returned.
      - If attributes are accessed _in isolation_ (e.g. `config.foo`), use `lazy = true;` so that `mkIf` conditions are evaluated *after* the attribute names are returned.
        This will be more robust and efficient, as the attribute values are not computed until it is needed.
```

Otherwise why not just:
```suggestion
      If the attribute set is used _in aggregate_ (e.g. `attrNames`, `toJSON`), use the default `lazy = false;`, so that `mkIf` conditions are evaluated *before* the attribute names are returned.

      If attributes are accessed _in isolation_ (e.g. `config.foo`), use `lazy = true;` so that `mkIf` conditions are evaluated *after* the attribute names are returned.
      This will be more robust and efficient, as the attribute values are not computed until it is needed.
```
