From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Thu, 29 Feb 2024 22:03:54 +0000
Message-ID: <290743.rc1508246475@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503276193@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503276193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508246475
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs b/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs
> @@ -248,13 +382,18 @@ impl fmt::Display for NixpkgsProblem {
>                      };
>                  let extra =
>                      if *empty_arg {
> -                        "Since the second `callPackage` argument is `{ }`, no manual `callPackage` (e.g. in `pkgs/top-level/all-packages.nix`) is needed anymore."
> +                        format!("Since the second `callPackage` argument is `{{ }}`, no manual `callPackage` in {} is needed anymore.", file.display())

Not entirely sure how to go about that. Maybe better as a separate PR in the future :)
