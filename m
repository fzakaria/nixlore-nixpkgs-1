From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Thu, 29 Feb 2024 21:37:34 +0000
Message-ID: <290743.rc1508222275@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503234197@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503234197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508222275
X-GitHub-Login: infinisil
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

In the future I'd like to move towards a tree-based structure for representing checking context and their results. Currently that already somewhat happens for the successful case with the ratchets, but there's no reason this couldn't also be done for the failing case in a more generic way. And once that exists, it's going to be easy to determine new errors.

So I'd like to keep it as is for now :D
