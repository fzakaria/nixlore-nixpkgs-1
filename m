From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Tue, 08 Oct 2024 11:12:14 +0000
Message-ID: <334680.rc1791678539@nixpkgs.nixlore.dev>
In-Reply-To: <334680.patch.4432827b76e5@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev> <334680.patch.4432827b76e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#discussion_r1791678539
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types/record.nix b/lib/types/record.nix
> @@ -0,0 +1,124 @@
> [...]
> +            ) defs
> +          );
> +          requiredFieldValues = mapAttrs (
> +            fieldName: fieldOption:
> +            builtins.addErrorContext "while evaluating the field `${fieldName}' of option `${showOption loc}'" (
> +              (mergeDefinitions (loc ++ [ fieldName ]) fieldOption.type (
> +                data.${fieldName} or [ ]
> +                # FIXME: isn't this handled by `mergeDefinitions` already?

```suggestion
```

No, because we aren't passing the whole option.

What about the default's priority though? This looks like it gets added as a regular definition; not a `mkOptionDefault` that gets replaced entirely by a regular definition.
