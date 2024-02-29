From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Thu, 29 Feb 2024 22:01:50 +0000
Message-ID: <290743.rc1508244533@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503269474@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503269474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508244533
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs b/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs
> @@ -158,12 +195,101 @@ impl fmt::Display for NixpkgsProblem {
> [...]
> +                    f,
> +                    "
> +                    - Because {} exists, the attribute `pkgs.{package_name}` must be defined like
> +
> +                        {package_name} = callPackage {} {{ /* ... */ }};
> +
> +                      This is however not the case: The first `callPackage` argument is the wrong path.
> +                      It is defined in {}:{}:{} as

I'll just use

```suggestion
                      However, in this PR, the first `callPackage` argument is the wrong path. See the definition in {}:{}:
```

Since the wrong path is more easily visible from the definition in the next line
