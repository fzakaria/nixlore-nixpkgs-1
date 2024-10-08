From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Tue, 08 Oct 2024 11:14:10 +0000
Message-ID: <334680.rc1791680860@nixpkgs.nixlore.dev>
In-Reply-To: <334680.patch.4432827b76e5@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev> <334680.patch.4432827b76e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#discussion_r1791680860
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types/record.nix b/lib/types/record.nix
> @@ -0,0 +1,124 @@
> [...]
> +            fieldName: fieldDefs:
> +            builtins.addErrorContext
> +              "while evaluating the wildcard field `${fieldName}' of option `${showOption loc}'"
> +              ((mergeDefinitions (loc ++ [ fieldName ]) wildcard.type fieldDefs).mergedValue)
> +          ) extraData;
> +      nestedTypes = fields' // {
> +        # potential collision with `_wildcard` field
> +        # TODO: should we prevent fields from having a wildcard?

```suggestion
        # TODO: should we prevent `fields` from having a `_wildcard`?
```

Seems easy and cheap enough, especially if we assert it here in the `nestedTypes` value, which I believe is only accessed when doing type merging, which is somewhat rare. (I'd have to check)
