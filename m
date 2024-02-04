From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 23:22:22 +0000
Message-ID: <285089.rc1477482119@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477108971@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477108971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477482119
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

The distinction regarding `None` vs `Err` is that:
- `None` is explained in the method doc comment:
  > If there's no guaranteed `callPackage` at that location, `None` is returned.
  
  This means it's something that the PR author can influence, and this might be handled in different ways (in this case, nothing is done for such cases).

- `Err` is for programmatic errors, indicating a bug that's not caused by the PR author. For example I/O errors, rnix parse errors (since cpp Nix will have already parsed it before, it means rnix has a bug), or often the case in this function, `rnix` AST fields are empty when they really shouldn't be (no idea why rnix has all AST fields optional..)
