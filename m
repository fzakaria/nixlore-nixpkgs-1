From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Mon, 26 Feb 2024 20:43:34 +0000
Message-ID: <290743.rc1503274047@nixpkgs.nixlore.dev>
In-Reply-To: <290743.patch.fb0a07229f81@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.patch.fb0a07229f81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1503274047
X-GitHub-Login: philiptaron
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
> +                        {package_name} = callPackage ./{} {{ /* ... */ }};
> +
> +                      This is however not the case.
> +                      It is defined in {}:{} as

```suggestion
                      However, in this PR, it isn't defined that way. See the definition in {}:{}
```
