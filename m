From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Fri, 01 Aug 2025 11:01:34 +0000
Message-ID: <405317.rc2247694843@nixpkgs.nixlore.dev>
In-Reply-To: <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2247694843
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1424,20 +1424,118 @@ let
> [...]
> +
> +      `withLocation` (Bool)
> +
> +      : Whether to preserve definitions original file location (`true` by default)
> +
> +    `option` (Option or Any)
> +
> +    : The option from which to transfer definitions, if defined.

```suggestion
    : The option from which to transfer definitions, if defined.
      Non-option values are silently ignored.
```

I doubt that this is a good thing.
Could we make this an error for direct invocations of this new function?
I *think* a better behavior would be to require an "option tree", which is an actual option, or an attrset of option trees. (Similar to how we interpret `options` in the module syntax, but for evaluated options in this case)
