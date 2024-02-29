From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Thu, 29 Feb 2024 21:48:20 +0000
Message-ID: <290743.rc1508231821@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503240590@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503240590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508231821
X-GitHub-Login: infinisil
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

Hmm I don't think that's entirely right. The failure is specifically in the PR itself, the transition from the base branch to the PRs branch. The branches by themselves don't contain such errors.

Instead for now I'll go with
```suggestion
                    writeln!(error_writer, "{}", "This PR introduces additional instances of discouraged patterns as listed above. Merging is discouraged but would not break the base branch.".yellow())?;
```
