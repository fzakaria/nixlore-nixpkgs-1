From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 23:18:52 +0000
Message-ID: <285089.rc1477477342@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477108971@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477108971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477477342
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +                "Node in {} does not have a parent node: {node:?}",
> +                self.path.display()
> +            )
> +        };
> +
> +        if attrpath_node.kind() != SyntaxKind::NODE_ATTRPATH {
> +            return Ok(None);
> +        }

Adding a comment here, this is to handle `inherit`'s
