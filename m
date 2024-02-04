From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 23:49:10 +0000
Message-ID: <285089.rc1477505106@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477110983@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477110983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477505106
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +pub enum ResolvedPath {
> +    /// Something like `./foo/${bar}/baz`, can't be known statically
> +    Interpolated,
> +    /// Something like `<nixpkgs>`, can't be known statically
> +    SearchPath,
> +    /// Path couldn't be resolved due to an IO error,
> +    /// e.g. if the path doesn't exist or you don't have the right permissions
> +    Unresolvable(std::io::Error),

I have seen it occur in PRs before, e.g. when you forget to `git add` files :)
