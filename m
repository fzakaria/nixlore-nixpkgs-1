From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Mon, 26 Feb 2024 20:11:54 +0000
Message-ID: <290743.rc1503238312@nixpkgs.nixlore.dev>
In-Reply-To: <290743.patch.2e8d778994b4@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.patch.2e8d778994b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1503238312
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/main.rs b/pkgs/test/nixpkgs-check-by-name/src/main.rs
> @@ -77,34 +73,67 @@ fn main() -> ExitCode {
> [...]
> +            // Base branch succeeds, the PR breaks it
>              for error in errors {
>                  writeln!(error_writer, "{}", error.to_string().red())?
>              }
> +            writeln!(
> +                error_writer,
> +                "{}",
> +                "This PR introduces the above problems, merging would break the base branch"

You know it's a comma splice.
```suggestion
                "This PR introduces the problems listed above. Please fix them before merging."
```
