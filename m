From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Mon, 05 Feb 2024 00:08:01 +0000
Message-ID: <285089.rc1477511474@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477112211@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477112211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477511474
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/references.rs b/pkgs/test/nixpkgs-check-by-name/src/references.rs
> @@ -63,20 +70,27 @@ fn check_path(
> [...]
> -                        })
> +                    check_path(
> +                        nix_file_cache,
> +                        relative_package_dir,
> +                        absolute_package_dir,
> +                        &entry_subpath,
> +                    )
> +                    .with_context(|| format!("Error while recursing into {}", subpath.display()))

Ah good point. it's the context for the recursion into the directory, so it should be for `subpath`. I'm moving the `with_context` one level up to make this more obvious.
