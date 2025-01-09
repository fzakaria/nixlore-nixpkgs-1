From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Thu, 09 Jan 2025 17:06:32 +0000
Message-ID: <334680.rc1909176037@nixpkgs.nixlore.dev>
In-Reply-To: <334680.rc1791680860@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev> <334680.rc1791680860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#discussion_r1909176037
X-GitHub-Login: MattSturgeon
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

The current `nestedTypes` is not returning the fields anymore, so this is no longer relevant.

Not sure on that design decision... If we do want to expose fields via `nestedTypes`, it could be as a `nestedTypes.fields` set.
