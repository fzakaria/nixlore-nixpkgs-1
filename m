From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sat, 03 Feb 2024 18:41:03 +0000
Message-ID: <285089.rc1477111485@nixpkgs.nixlore.dev>
In-Reply-To: <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477111485
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +        // Join the file's parent directory and the path expression, then resolve it
> +        // FIXME: Expressions like `../../../../foo/bar/baz/qux` or absolute paths
> +        // may resolve close to the original file, but may have left the relative_to.
> +        // That should be checked more strictly
> +        match self.parent_dir.join(Path::new(&text)).canonicalize() {
> +            Err(resolution_error) => ResolvedPath::Unresolvable(resolution_error),
> +            Ok(resolved) =>
> +            // Check if it's within relative_to

Does this flow better if the comment is moved down a line?
