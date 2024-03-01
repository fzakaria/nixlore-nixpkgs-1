From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Fri, 01 Mar 2024 05:43:37 +0000
Message-ID: <290743.rc1508507021@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503233053@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503233053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508507021
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/main.rs b/pkgs/test/nixpkgs-check-by-name/src/main.rs
> @@ -77,34 +73,67 @@ fn main() -> ExitCode {
> [...]
> -        Failure(errors) => {
> +    match (base_result, main_result) {
> +        (Failure(_), Failure(errors)) => {
> +            // Base branch fails and the PR doesn't fix it and may also introduce additional problems
> +            for error in errors {
> +                writeln!(error_writer, "{}", error.to_string().red())?
> +            }
> +            writeln!(error_writer, "{}", "The base branch is broken and still has above problems with this PR, these need to be fixed first.\nConsider reverting the PR that introduced these problems in order to prevent more failures of unrelated PRs.".yellow())?;

Yes, that works.
