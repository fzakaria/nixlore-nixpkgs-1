From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Tue, 09 Jan 2024 22:18:03 +0000
Message-ID: <275539.rc1446679592@nixpkgs.nixlore.dev>
In-Reply-To: <275539.patch.57afdc545bdc@nixpkgs.nixlore.dev>
References: <275539@nixpkgs.nixlore.dev> <275539.patch.57afdc545bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539#discussion_r1446679592
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs b/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs
> @@ -213,6 +227,53 @@ impl fmt::Display for NixpkgsProblem {
> [...]
> +                }
> +            },
> +            NixpkgsProblem::NewPackageNotUsingByName { package_name, call_package_path, empty_arg } => {
> +                let call_package_arg =
> +                    if let Some(path) = &call_package_path {
> +                        format!("./{}", path.display())
> +                    } else {
> +                        "...".into()

For my notes: [pkgs/test/nixpkgs-check-by-name/tests/new-package-non-by-name/expected](https://github.com/NixOS/nixpkgs/pull/275539/files#diff-1c1e6bc11bf7b0b34e539456211d57c10e9418043fda5d9c3e512a5ee96c4a51) is the test of this.
