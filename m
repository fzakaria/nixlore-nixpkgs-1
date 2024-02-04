From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 23:54:23 +0000
Message-ID: <285089.rc1477507890@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477111138@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477111138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477507890
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +
> +impl NixFile {
> +    /// Statically resolves a Nix path expression and checks that it's within an absolute path
> +    /// path
> +    ///
> +    /// E.g. for the path expression `./bar.nix` in `./foo.nix` and an absolute path of the
> +    /// current directory, the function returns `ResolvedPath::Within(./bar.nix)`
> +    pub fn static_resolve_path(&self, node: ast::Path, relative_to: &Path) -> ResolvedPath {

Hmm I'm not sure, it definitely can't resolve arbitrary Nix path expressions, because that would require Nix evaluation. So static here refers to not doing any evaluation.
