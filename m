From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Thu, 29 Feb 2024 22:05:00 +0000
Message-ID: <290743.rc1508247320@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503279549@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503279549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508247320
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs b/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs
> @@ -271,3 +410,30 @@ impl fmt::Display for NixpkgsProblem {
> [...]
> +    // FIXME: Clean these unwrap's up
> +    // But these should never trigger because we only call this function with relative paths, and only
> +    // with `from_file` being an actual file (so there's always a parent)
> +    let from = RelativePath::from_path(&from_file)
> +        .unwrap()
> +        .parent()
> +        .unwrap();
> +    let to = RelativePath::from_path(&to_file).unwrap();

Sounds good to me!
