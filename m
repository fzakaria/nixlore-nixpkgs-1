From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Thu, 29 Feb 2024 21:43:26 +0000
Message-ID: <290743.rc1508227574@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503238312@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503238312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508227574
X-GitHub-Login: infinisil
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

I'll go with
```suggestion
                "This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break."

```

I think it's important to mention that the base branch would break to really highlight that merging is not okay.
