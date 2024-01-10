From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Wed, 10 Jan 2024 18:31:40 +0000
Message-ID: <275539.rc1447775496@nixpkgs.nixlore.dev>
In-Reply-To: <275539.rc1446676152@nixpkgs.nixlore.dev>
References: <275539@nixpkgs.nixlore.dev> <275539.rc1446676152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539#discussion_r1447775496
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs b/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs
> @@ -213,6 +227,53 @@ impl fmt::Display for NixpkgsProblem {
> [...]
> +                        format!("./{}", path.display())
> +                    } else {
> +                        "...".into()
> +                    };
> +                if *empty_arg {
> +                    write!(
> +                        f,
> +                        "pkgs.{package_name}: This top-level package was previously defined in {}, but is now manually defined as `callPackage {call_package_arg} {{ }}` (e.g. in `pkgs/top-level/all-packages.nix`). This should not be necessary, please move the package back and remove the manual `callPackage`.",

Semicolon feels a bit weird, I just removed the "This should not be necessary" part. That part of the sentence itself shouldn't be necessary. If we discover cases where it's still necessary we can reconsider
