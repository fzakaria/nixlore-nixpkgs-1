From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 23:14:47 +0000
Message-ID: <285089.rc1477475528@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477108487@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477108487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477475528
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +        line: usize,
> +        column: usize,
> +        relative_to: &Path,
> +    ) -> anyhow::Result<Option<CallPackageArgumentInfo>> {
> +        let Some(attrpath_value) = self.attrpath_value_at(line, column)? else {
> +            return Ok(None);
> +        };
> +        self.attrpath_value_call_package_argument_info(attrpath_value, relative_to)

Doesn't quite work here unfortunately because `attrpath_value_call_package_argument_info` returns a `Result<Option<..>, ..>`

I could use a `match` or `if let Some` instead here, but I felt like using the same style as in the code below
