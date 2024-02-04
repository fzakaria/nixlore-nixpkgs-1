From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 23:43:47 +0000
Message-ID: <285089.rc1477504008@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477110311@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477110311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477504008
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +                // This means it's something like `foo = self.callPackage <arg2> <arg1>`.
> +                // We also end up here for e.g. `pythonPackages.callPackage`, but the
> +                // callPackage-mocking method will take care of not triggering for this case.
> +
> +                if select.default_expr().is_some() {
> +                    // Very odd case, but this would be `foo = self.callPackage or true ./test.nix {}
> +                    // (yes this is valid Nix code)
> +                    return Ok(None);

In spirit of https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477482119 I'd like to keep the `None` here.
