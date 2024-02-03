From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sat, 03 Feb 2024 18:16:40 +0000
Message-ID: <285089.rc1477108487@nixpkgs.nixlore.dev>
In-Reply-To: <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477108487
X-GitHub-Login: philiptaron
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

This is a fine way to structure control flow; consider also using `Option::map` for fluent syntax. That'd be the "Rusty" way to do it, I think.
