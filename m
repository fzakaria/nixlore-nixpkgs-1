From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: emphasize trade-off between versionCheckHook and testers.testVersion
Date: Sat, 25 Jan 2025 19:57:10 +0000
Message-ID: <344321.rc1929601390@nixpkgs.nixlore.dev>
In-Reply-To: <344321.rc1929571685@nixpkgs.nixlore.dev>
References: <344321@nixpkgs.nixlore.dev> <344321.rc1929571685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344321#discussion_r1929601390
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -169,7 +169,7 @@ The build will fail if `shellcheck` finds any issues.
>  
>  Checks that the output from running a command contains the specified version string in it as a whole word.
>  
> -NOTE: In most cases, [`versionCheckHook`](#versioncheckhook) should be preferred, but this function is provided and documented here anyway. The motivation for adding either tests would be:
> +NOTE: This is a check you add to `passthru.tests` which is mainly run by ofborg but not hydra. If you want a version check failure to block the build altogether, then [`versionCheckHook`](#versioncheckhook) is the tool you're looking for. The motivation for adding either of these checks would be:

> I'm afraid that readers won't figure out by themselves that it is recommended for almost all packages to do block the build in case they are modified in a way that makes a --version check fail.

Why should this be "almost all packages"? (This is not a literal question, as there has been plenty of debate on it already. Please see my comment above)

I feel like this suggestion is just a sneaky way of going back to the status quo of plain recommending versionCheckHook over testers.testVersion. It completely misses the main goal of this PR, which is to encourage package maintainers to instead use their best judgement in what would be important for each package
