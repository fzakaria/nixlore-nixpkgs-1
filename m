From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lib: add option parameter for default value priority
Date: Mon, 25 Mar 2024 21:28:47 +0000
Message-ID: <296979.rc1538261400@nixpkgs.nixlore.dev>
In-Reply-To: <296979.patch.75ca5935f1fa@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev> <296979.patch.75ca5935f1fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979#discussion_r1538261400
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -780,9 +780,11 @@ let
> [...]
>      let
>        # Add in the default value for this option, if any.
> -      defs' =
> -          (optional (opt ? default)
> -            { file = head opt.declarations; value = mkOptionDefault opt.default; }) ++ defs;
> +      defs' = (optional (opt ? default) {
> +        file = head opt.declarations;
> +        value = (if opt.additive or false then id else mkOptionDefault) opt.default;

I don't think additive is quite the right term. Many types are mergeable, and `additive = false` would not negate that. That'd be unexpected.

I think we could perhaps simplify this to:

```suggestion
        value = mkOverride (opt.defaultPriority or defaultPriority) opt.default;
```

This simplifies the implementation a bit, uses the existing terminology (no conflicts there) and is a bit more powerful (for what it's worth).

Yet another possible syntax would be something like `mkOption { baseDefinition = v; }` (instead of `mkOption { default = v; additive = true; }`), but I think I prefer my prior suggestion.
