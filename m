From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: emphasize trade-off between versionCheckHook and testers.testVersion
Date: Sun, 26 Jan 2025 15:47:19 +0000
Message-ID: <344321.rc1929803921@nixpkgs.nixlore.dev>
In-Reply-To: <344321.rc1929571685@nixpkgs.nixlore.dev>
References: <344321@nixpkgs.nixlore.dev> <344321.rc1929571685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344321#discussion_r1929803921
X-GitHub-Login: pbsds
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

```suggestion
NOTE: This is a check you add to `passthru.tests` which is mainly run by OfBorg, but not in Hydra. If you want a version check failure to block the build altogether, then [`versionCheckHook`](#versioncheckhook) is the tool you're looking for (and reccomended for quick builds). The motivation for adding either of these checks would be:
```
