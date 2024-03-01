From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Fri, 01 Mar 2024 01:45:38 +0000
Message-ID: <290743.rc1508389431@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503261662@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503261662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508389431
X-GitHub-Login: infinisil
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

Though for this specific error it's a fairly straightforward improvement, which I now implemented with https://github.com/NixOS/nixpkgs/pull/290743/commits/7858f062884e2318dda212ab7cc1ceda871195b2 :)
