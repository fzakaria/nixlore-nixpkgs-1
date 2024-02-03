From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sat, 03 Feb 2024 18:29:19 +0000
Message-ID: <285089.rc1477110114@nixpkgs.nixlore.dev>
In-Reply-To: <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477110114
X-GitHub-Login: philiptaron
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

Does this case occur in real nixpkgs?
