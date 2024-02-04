From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 23:56:23 +0000
Message-ID: <285089.rc1477508294@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477111406@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477111406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477508294
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +            // these in rnix
> +            return ResolvedPath::SearchPath;
> +        }
> +
> +        // Join the file's parent directory and the path expression, then resolve it
> +        // FIXME: Expressions like `../../../../foo/bar/baz/qux` or absolute paths
> +        // may resolve close to the original file, but may have left the relative_to.
> +        // That should be checked more strictly

Indeed. I have some [older code](https://github.com/nixpkgs-architecture/nix-spp/blob/2a6ff6cb2a74f55032aa48531eac5a14dc4fc2bb/src/index.rs#L199) that implements pretty much this, but that's for another PR.
