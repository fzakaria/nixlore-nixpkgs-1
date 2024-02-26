From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Mon, 26 Feb 2024 20:19:58 +0000
Message-ID: <290743.rc1503249653@nixpkgs.nixlore.dev>
In-Reply-To: <290743.patch.5981aff2125b@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.patch.5981aff2125b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1503249653
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -158,6 +166,22 @@ impl NixFile {
> [...]
> +            // This is the only other way how `builtins.unsafeGetAttrPos` can return
> +            // attribute positions, but we only look for ones like `<attr-path> = <value>`, so
> +            // ignore this
> +            return Ok(Err(node.to_string()));
> +        } else {
> +            // However, anything else is not expected and smells like a bug
> +            anyhow::bail!(
> +                "Node in {} is neither an attribute node, nor an inherit node: {node:?}",

Stupid [English grammar and punctuation nitpick](https://english.stackexchange.com/questions/375939/neither-nor-comma).

```suggestion
                "Node in {} is neither an attribute node nor an inherit node: {node:?}",
```
