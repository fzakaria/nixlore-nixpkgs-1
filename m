From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Mon, 26 Feb 2024 20:08:57 +0000
Message-ID: <290743.rc1503234197@nixpkgs.nixlore.dev>
In-Reply-To: <290743.patch.2e8d778994b4@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.patch.2e8d778994b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1503234197
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/main.rs b/pkgs/test/nixpkgs-check-by-name/src/main.rs
> @@ -77,34 +73,67 @@ fn main() -> ExitCode {
> [...]
> -    match check_result {
> -        Failure(errors) => {
> +    match (base_result, main_result) {
> +        (Failure(_), Failure(errors)) => {
> +            // Base branch fails and the PR doesn't fix it and may also introduce additional problems
> +            for error in errors {
> +                writeln!(error_writer, "{}", error.to_string().red())?
> +            }

One thing I do on a linter at work is to use [`itertools::merge_join_by`](https://docs.rs/itertools/latest/itertools/fn.merge_join_by.html) to diff the two sets of errors and show which ones are continuing and which ones are newly introduced. We could do that here by mapping `ToString::to_string` over the two error sets, maybe sorting them, then grouping them into the three sorts:

1. Already there, not fixed.
2. Already there, fixed in this revision
3. Newly introduced in this revision.

I think it's a neat trick, and worth considering here.
