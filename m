From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Fri, 01 Aug 2025 11:07:58 +0000
Message-ID: <405317.rc2247704583@nixpkgs.nixlore.dev>
In-Reply-To: <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2247704583
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1424,20 +1424,118 @@ let
> [...]
> +    ```
> +
> +    # Example
> +
> +    ```nix
> +    { options, ... }:
> +    {
> +      # 'bar' might not always be declared in the current module-set.

Wasn't immediately clear what was the purpose of this line.

```suggestion
      # Use the `. or` operator when an option may not be present. (e.g. not in `imports` or the `modules` in `evalModules`/`submodule`)
      # https://nix.dev/manual/nix/stable/language/operators#attribute-selection
```
