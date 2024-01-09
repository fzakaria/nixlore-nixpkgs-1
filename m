From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Tue, 09 Jan 2024 22:20:30 +0000
Message-ID: <275539.rc1446681315@nixpkgs.nixlore.dev>
In-Reply-To: <275539.patch.57afdc545bdc@nixpkgs.nixlore.dev>
References: <275539@nixpkgs.nixlore.dev> <275539.patch.57afdc545bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539#discussion_r1446681315
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs b/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs
> @@ -213,6 +227,53 @@ impl fmt::Display for NixpkgsProblem {
> [...]
> +                    if *empty_arg {
> +                        "Since the second `callPackage` argument is `{ }`, no manual `callPackage` (e.g. in `pkgs/top-level/all-packages.nix`) is needed anymore."
> +                    } else {
> +                        "Since the second `callPackage` argument is not `{ }`, the manual `callPackage` (e.g. in `pkgs/top-level/all-packages.nix`) is still needed."
> +                    };
> +                write!(
> +                    f,
> +                    "pkgs.{package_name}: This is a new top-level package of the form `callPackage {call_package_arg} {{ }}`, as such it must be defined in {}, see `pkgs/by-name/README.md` for more details. {extra}",

Comma splice, add period to avoid.

This is a new top-level package of the form `callPackage {call_package_arg} {{ }}`. Define it in {}. See `pkgs/by-name/README.md` for more details.
