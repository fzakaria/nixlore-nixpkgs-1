From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: init `mkAliasDefinitionsWith`; simplify `doRename`; add `withLocation`
Date: Fri, 01 Aug 2025 12:03:09 +0000
Message-ID: <405317.rc2247806462@nixpkgs.nixlore.dev>
In-Reply-To: <405317.rc2247677640@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev> <405317.rc2247677640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317#discussion_r2247806462
X-GitHub-Login: MattSturgeon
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

> The origin's type is largely or completely ignored, isn't it?

Yes, completely ignored. That's what this documentation is attempting to convey to potentially unaware users.

To users less familiar with the module system, it may not be obvious that copying definitions behaves differently to copying an already merged value.
