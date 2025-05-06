From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update.nix: Fix reverse toposort with independent packages
Date: Tue, 06 May 2025 21:41:27 +0000
Message-ID: <404751.rc2076353270@nixpkgs.nixlore.dev>
In-Reply-To: <404751.patch.ba986f9464df@nixpkgs.nixlore.dev>
References: <404751@nixpkgs.nixlore.dev> <404751.patch.ba986f9464df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404751#discussion_r2076353270
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -116,10 +119,20 @@ def requisites_to_attrs(
> [...]
>      for dependent, dependencies in graph.items():
> +        if not dependencies:
> +            reversed_graph.setdefault(
> +                FAKE_ROOT_FOR_INDEPENDENT_DEPENDENCIES,
> +                set(),
> +            ).add(dependent)
> +            continue
> +

```suggestion
        dependencies = dependencies or FAKE_ROOTS_FOR_INDEPENDENT_DEPENDENCIES
```
