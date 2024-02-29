From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Thu, 29 Feb 2024 22:09:20 +0000
Message-ID: <290743.rc1508250877@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503289041@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503289041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508250877
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs b/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs
> @@ -248,13 +382,18 @@ impl fmt::Display for NixpkgsProblem {
> [...]
> +                writedoc!(
>                      f,
> -                    "pkgs.{package_name}: This is a new top-level package of the form `callPackage {call_package_arg} {{ }}`. Please define it in {} instead. See `pkgs/by-name/README.md` for more details. {extra}",
> +                    "
> +                    - Attribute `pkgs.{package_name}` is a new top-level package using `pkgs.callPackage {call_package_arg} {{ /* ... */ }}`.
> +                      Please define it in {} instead.
> +                      See `pkgs/by-name/README.md` for more details.
> +                      {extra}

Agreed, doing that!
