From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sat, 03 Feb 2024 18:51:44 +0000
Message-ID: <285089.rc1477112640@nixpkgs.nixlore.dev>
In-Reply-To: <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477112640
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/references.rs b/pkgs/test/nixpkgs-check-by-name/src/references.rs
> @@ -92,91 +106,88 @@ fn check_path(
> [...]
> -            if node.kind() != NODE_PATH {
> -                // We're only interested in Path expressions
> -                Success(())
> -            } else if node.children().count() != 0 {
> +            // We're only interested in Path expressions
> +            let Some(path) = rnix::ast::Path::cast(node) else {
> +                return Success(());
> +            };

Future: I'd appreciate a method on `NixFile` that accepted a Fn closure called with text, line, and path. I think that would let you make `syntax_root` not `pub`
