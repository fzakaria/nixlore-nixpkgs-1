From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 23:31:13 +0000
Message-ID: <285089.rc1477492444@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477109148@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477109148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477492444
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +                "Node in {} is not an attribute path value node: {attrpath_value_node:?}",
> +                self.path.display()
> +            )
> +        }
> +        // attrpath_value_node looks like "foo.bar = 10;"
> +
> +        // unwrap is fine because we confirmed that we can cast with the above check
> +        Ok(Some(ast::AttrpathValue::cast(attrpath_value_node).unwrap()))

For now I'm adding a comment explaining this here.
