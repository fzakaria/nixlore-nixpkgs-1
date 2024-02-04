From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 23:24:01 +0000
Message-ID: <285089.rc1477487117@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477109080@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477109080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477487117
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +        };
> +
> +        if !ast::AttrpathValue::can_cast(attrpath_value_node.kind()) {
> +            anyhow::bail!(
> +                "Node in {} is not an attribute path value node: {attrpath_value_node:?}",
> +                self.path.display()
> +            )
> +        }

Confusingly, there's both `NODE_ATTRPATH` (e.g. `foo.bar`) and `NODE_ATTRPATH_VALUE` (`foo.bar = some_value;`). Here we're validating that the parent of the `NODE_ATTRPATH` is a `NODE_ATTRPATH_VALUE` :)
