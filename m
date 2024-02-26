From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Mon, 26 Feb 2024 20:26:52 +0000
Message-ID: <290743.rc1503256588@nixpkgs.nixlore.dev>
In-Reply-To: <290743.patch.fb0a07229f81@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.patch.fb0a07229f81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1503256588
X-GitHub-Login: philiptaron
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

This appears to be a common type. No need to extract it yet, but things might get nicer if both more uses appear and it gets extracted.
