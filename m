From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Fri, 01 Mar 2024 05:48:51 +0000
Message-ID: <290743.rc1508509715@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503261662@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503261662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508509715
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs b/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs
> @@ -158,12 +195,101 @@ impl fmt::Display for NixpkgsProblem {
> [...]
> -                    relative_package_file.display()
> +                    "
> +                    - Because {} exists, the attribute `pkgs.{package_name}` must be defined like
> +
> +                        {package_name} = callPackage ./{} {{ /* ... */ }};
> +
> +                      Notably the second argument must not be empty, which is not the case.
> +                      It is defined in {}:{} as

Nice! I like it a lot.
