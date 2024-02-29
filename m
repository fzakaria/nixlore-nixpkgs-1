From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Thu, 29 Feb 2024 21:40:11 +0000
Message-ID: <290743.rc1508224592@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503235474@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503235474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508224592
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/main.rs b/pkgs/test/nixpkgs-check-by-name/src/main.rs
> @@ -77,34 +73,67 @@ fn main() -> ExitCode {
> [...]
> +            Ok(false)
> +        }
> +        (Failure(_), Success(_)) => {
> +            // Base branch fails, but the PR fixes it
> +            writeln!(
> +                error_writer,
> +                "{}",
> +                "The base branch was broken, but this PR fixes it, nice job!".green()

I'd like to avoid `;` because I don't think it's ever needed :P

I think this is okay:
```suggestion
                "The base branch is broken, but this PR fixes it. Nice job!".green()
```
