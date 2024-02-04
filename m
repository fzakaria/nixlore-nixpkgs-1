From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 23:40:36 +0000
Message-ID: <285089.rc1477503316@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477110137@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477110137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477503316
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs b/pkgs/test/nixpkgs-check-by-name/src/nix_file.rs
> @@ -0,0 +1,508 @@
> [...]
> +                Some(p)
> +            } else {
> +                // We can't statically know an existing path inside Nixpkgs used as <arg2>
> +                None
> +            }
> +        } else {
> +            // <arg2> is not a path, but rather e.g. an inline expression
> +            None

See https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477503041

This case does indeed occur though, e.g. https://github.com/NixOS/nixpkgs/blob/7ece42702159f2cca6f7f2238d32be4f1830eee1/pkgs/top-level/all-packages.nix#L171-L177
