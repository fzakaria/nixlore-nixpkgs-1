From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Tue, 09 Jan 2024 22:13:15 +0000
Message-ID: <275539.rc1446676152@nixpkgs.nixlore.dev>
In-Reply-To: <275539.patch.57afdc545bdc@nixpkgs.nixlore.dev>
References: <275539@nixpkgs.nixlore.dev> <275539.patch.57afdc545bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539#discussion_r1446676152
X-GitHub-Login: philiptaron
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

Comma splice in the last sentence. Replace comma with semicolon.

> This should not be necessary; please move the package back and remove the manual `callPackage`.
