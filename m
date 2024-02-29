From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Thu, 29 Feb 2024 21:56:52 +0000
Message-ID: <290743.rc1508239393@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503256588@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503256588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508239393
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs b/pkgs/test/nixpkgs-check-by-name/src/nixpkgs_problem.rs
> @@ -40,9 +43,41 @@ pub enum NixpkgsProblem {
> [...]
> -    WrongCallPackage {
> -        relative_package_file: PathBuf,
> +    EmptyArgument {
> +        package_name: String,
> +        file: PathBuf,
> +        line: usize,
> +        column: usize,
> +        definition: String,

That's one of the main reasons I want to go for some generic tree-like context representation as mentioned in https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508222275. Am eyeing this for the future :)
