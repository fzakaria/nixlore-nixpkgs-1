From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Fri, 01 Aug 2025 10:45:54 +0000
Message-ID: <405317.rc2247657229@nixpkgs.nixlore.dev>
In-Reply-To: <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2247657229
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1424,20 +1424,118 @@ let
> [...]
> +      # Set `withLocation = false` to preserve existing behaviour. TODO: Should it be true?
> +      withLocation = false;
> +    };
> +
> +  /**
> +    A function which transfers all definitions from one option to another.
> +    This is useful for renaming options, and also for including properties from
> +    another module system, including sub-modules.

The documentation team recommends to use a line per sentence.
It makes the diffs clearer, suggestions easier, and saves reflowing effort. (if not also other things I forgot)
