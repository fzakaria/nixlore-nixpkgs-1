From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Fri, 01 Aug 2025 10:51:18 +0000
Message-ID: <405317.rc2247677640@nixpkgs.nixlore.dev>
In-Reply-To: <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.patch.4cd99ba51d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2247677640
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1424,20 +1424,118 @@ let
> [...]
> +    which preserves the option's _overall_ override priority.
> +
> +    :::
> +
> +    :::{.caution}
> +
> +    Transferring definitions to an option with a different `type` may result in
> +    the unexpected merge semantics.

The origin's type is largely or completely ignored, isn't it?
We could test that in `modules.sh` to be sure, by putting a `type = abort "do not use the origin type";` or something similar if it's not _completely_ ignored.
