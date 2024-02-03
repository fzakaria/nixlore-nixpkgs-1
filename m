From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sat, 03 Feb 2024 18:47:48 +0000
Message-ID: <285089.rc1477112211@nixpkgs.nixlore.dev>
In-Reply-To: <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.patch.37a54e3ad58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477112211
X-GitHub-Login: philiptaron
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

Is this an error with `subpath` or `entry_subpath`, actually?
