From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Wed, 06 Aug 2025 15:00:01 +0000
Message-ID: <405317.rc2257484431@nixpkgs.nixlore.dev>
In-Reply-To: <405317.rc2247711285@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.rc2247711285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2257484431
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1424,20 +1424,118 @@ let
> [...]
>    # If a priority is not set, it assumes a priority of defaultOverridePriority.
>    mkAliasAndWrapDefsWithPriority =
> -    wrap: option:
> +    wrapper:
> +    mkAliasDefinitionsWith {
> +      inherit wrapper;
> +      # Set `withLocation = false` to preserve existing behaviour. TODO: Should it be true?
> +      withLocation = false;

Yes, we have a bit of ambiguity here. `loc` and `prefix` often relate to option paths as used by `showOption`; while `location`, `file`, and `_file` usually relate to the on-disk location of an option, definition, or module.

I'm not convinced `loc` should _always_ be replaced with `prefix`: I would only make that change when the option-path is actually the prefix of a longer path.

Regardless, I think I still prefer "location" to "file" here, since the definition location isn't _always_ an actual file.
