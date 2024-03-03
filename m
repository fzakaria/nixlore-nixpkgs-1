From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Sun, 03 Mar 2024 06:28:40 +0000
Message-ID: <292310.rc1510194172@nixpkgs.nixlore.dev>
In-Reply-To: <292310.patch.9f1b6f705761@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.patch.9f1b6f705761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1510194172
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -2,78 +2,122 @@
> [...]
> -
> -     Type:
> -       assertOneOf :: String -> ComparableVal -> List ComparableVal -> Bool
> +  assertMsg = pred: msg: pred || builtins.throw msg;
> +
> +  /**
> +    Specialized `assertMsg` for checking if `val` is one of the elements
> +    of the list `xs`. Useful for checking enums.

```suggestion
    Specialized `assertMsg` for checking if `val` is one of the elements of the list `xs`.
    Useful for checking enums.
```

I'm a bit conflicted on this, so do what makes more sense:
(applies to other functions too)
- The docs team prefers to use one line per sentence, because it makes it much easier to suggest changes (the GitHub interface for suggestions is based on lines).
- However, this is inside Nix code, so I understand there may be restrictions/style guides on column size or whatever, in which case I think these restrictions/styles have higher priority

(thinking about it, we have an RFC to get consistent styling for the entirely of Nixpkgs - @infinisil do you have any idea if this is something we should bring up on the Nixpkgs formatting RFC? I looked at their big haskell PR with the formatter implementation, and from the tests looks like they don't enforce anything on comments, but I couldn't tell)
