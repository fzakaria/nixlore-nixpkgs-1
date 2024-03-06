From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add details on `mapAttrsRecursive[Cond]`
Date: Wed, 06 Mar 2024 06:25:19 +0000
Message-ID: <293509.rc1513884593@nixpkgs.nixlore.dev>
In-Reply-To: <293509.patch.3c22bb9942ca@nixpkgs.nixlore.dev>
References: <293509@nixpkgs.nixlore.dev> <293509.patch.3c22bb9942ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293509#discussion_r1513884593
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -680,52 +680,50 @@ rec {
> [...]
> -     see `mapAttrsRecursiveCond`.
> +    For a function that gives you control over what counts as a leaf, see `mapAttrsRecursiveCond`.
>  
> -     Example:
> -       mapAttrsRecursive (path: value: concatStringsSep "-" (path ++ [value]))
> -         { n = { a = "A"; m = { b = "B"; c = "C"; }; }; d = "D"; }
> -       => { n = { a = "n-a-A"; m = { b = "n-m-b-B"; c = "n-m-c-C"; }; }; d = "d-D"; }
> +    Example:

Since you moved to RFC145 docstrings, these won't work as you expect anymore: they're just normal text now. To have these as sections again, you'll need to be explicit with the headers and will need to adjust the content of the examples too.

```suggestion
    # Examples
```
