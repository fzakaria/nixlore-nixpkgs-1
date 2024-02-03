From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sat, 03 Feb 2024 18:39:21 +0000
Message-ID: <285089.rc1477111187@nixpkgs.nixlore.dev>
In-Reply-To: <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477111187
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +    /// Statically resolves a Nix path expression and checks that it's within an absolute path
> +    /// path
> +    ///
> +    /// E.g. for the path expression `./bar.nix` in `./foo.nix` and an absolute path of the
> +    /// current directory, the function returns `ResolvedPath::Within(./bar.nix)`
> +    pub fn static_resolve_path(&self, node: ast::Path, relative_to: &Path) -> ResolvedPath {
> +        if node.parts().count() != 1 {
> +            // Only if there's more than 1 interpolated part, it's of the form `./foo/${bar}/baz`.

Drop "only"
