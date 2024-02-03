From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sat, 03 Feb 2024 18:50:25 +0000
Message-ID: <285089.rc1477112525@nixpkgs.nixlore.dev>
In-Reply-To: <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477112525
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/references.rs b/pkgs/test/nixpkgs-check-by-name/src/references.rs
> @@ -92,91 +106,88 @@ fn check_path(
> [...]
> -                Success(())
> -            } else if node.children().count() != 0 {
> +            // We're only interested in Path expressions
> +            let Some(path) = rnix::ast::Path::cast(node) else {
> +                return Success(());
> +            };
> +
> +            use crate::nix_file::ResolvedPath::*;

Opinion: I think it's clearer to just use the `ResolvedPath::` names.
