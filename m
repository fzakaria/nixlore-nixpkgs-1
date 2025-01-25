From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: emphasize trade-off between versionCheckHook and testers.testVersion
Date: Sat, 25 Jan 2025 16:29:24 +0000
Message-ID: <344321.rc1929571685@nixpkgs.nixlore.dev>
In-Reply-To: <344321.patch.4762d9ba6e8c@nixpkgs.nixlore.dev>
References: <344321@nixpkgs.nixlore.dev> <344321.patch.4762d9ba6e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344321#discussion_r1929571685
X-GitHub-Login: doronbehar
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

The whole point of the long debate that was present in previous revisions of this PR and also in other places, was whether do we want by default, to recommend people to make a failing `--version` test block the build. The new phrasing you are suggesting indeed encapsulates the whole essence of the debate and the advantage of `versionCheckHook`, but you removed the recommendation to make a failing `--version` test block the build - which slightly defeats the original motivation for creating `versionCheckHook`.

I'm afraid that readers won't figure out by themselves that it is recommended for almost all packages to do block the build in case they are modified in a way that makes a `--version` check fail. Hence I'd suggest (on top of @getchoo's suggestion):

```suggestion
NOTE: This is a check you add to `passthru.tests`, which is mainly run by OfBorg, but not in Hydra. If you want a version check failure to block the build altogether (recommended in most cases), then [`versionCheckHook`](#versioncheckhook) is the tool you're looking for. The motivation for adding either of these checks would be:
```
