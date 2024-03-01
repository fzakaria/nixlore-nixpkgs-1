From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Fri, 01 Mar 2024 05:47:27 +0000
Message-ID: <290743.rc1508508946@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503240590@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503240590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508508946
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/main.rs b/pkgs/test/nixpkgs-check-by-name/src/main.rs
> @@ -77,34 +73,67 @@ fn main() -> ExitCode {
> [...]
> +        (Success(base), Success(main)) => {
> +            // Both base and main branch succeed, check ratchet state
> +            match ratchet::Nixpkgs::compare(base, main) {
> +                Failure(errors) => {
> +                    for error in errors {
> +                        writeln!(error_writer, "{}", error.to_string().red())?
> +                    }
> +                    writeln!(error_writer, "{}", "This PR introduces the above problems compared to the base branch, merging is discouraged, but would not break the base branch".yellow())?;

That's substantially clearer than the original. 👍🏻
