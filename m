From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Fri, 01 Aug 2025 11:12:01 +0000
Message-ID: <405317.rc2247711285@nixpkgs.nixlore.dev>
In-Reply-To: <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2247711285
X-GitHub-Login: roberth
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

thought: We should probably `s/loc/prefix` in many places to remove that ambiguity, but this is the rightful meaning of the word, so no action required here.
