From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tests.nixpkgs-check-by-name: Implement gradual empty arg check migration
Date: Thu, 14 Dec 2023 17:10:00 +0000
Message-ID: <272395.rc1427005450@nixpkgs.nixlore.dev>
In-Reply-To: <272395.patch.74e8b38dbe80@nixpkgs.nixlore.dev>
References: <272395@nixpkgs.nixlore.dev> <272395.patch.74e8b38dbe80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272395#discussion_r1427005450
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/main.rs b/pkgs/test/nixpkgs-check-by-name/src/main.rs
> @@ -68,33 +66,25 @@ fn main() -> ExitCode {
> [...]
> -pub fn check_nixpkgs<W: io::Write>(
> -    nixpkgs_path: &Path,
> -    version: Version,
> -    eval_accessible_paths: Vec<&Path>,
> +pub fn process<W: io::Write>(
> +    base_nixpkgs: Option<&Path>,
> +    main_nixpkgs: &Path,
> +    eval_accessible_paths: &Vec<&Path>,

Same slice nit.
