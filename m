From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 23:39:24 +0000
Message-ID: <285089.rc1477503041@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477110114@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477110114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477503041
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +        // Check that <arg2> is a path expression
> +        let path = if let Expr::Path(actual_path) = arg2 {
> +            // Try to statically resolve the path and turn it into a nixpkgs-relative path
> +            if let ResolvedPath::Within(p) = self.static_resolve_path(actual_path, relative_to) {
> +                Some(p)
> +            } else {
> +                // We can't statically know an existing path inside Nixpkgs used as <arg2>
> +                None

The one legitimate case might be `./foo/${bar}/baz`, which we can't resolve statically, but could be a totally valid path. Cases like search paths (`<nixpkgs>`) could also occur theoretically, but I hope nobody uses that. Same for cases of paths outside Nixpkgs, pointing into `/nix/store` for example.

These are fairly odd cases, but I think the code here should not be concerned about handling these. It really just needs to check if the attribute is of the form `<attr> = callPackage <arg1> <arg2>` and return information about `<arg1>` and `<arg2>`.
