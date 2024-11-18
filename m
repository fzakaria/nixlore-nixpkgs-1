From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Mon, 18 Nov 2024 20:00:25 +0000
Message-ID: <355053.rc1847179151@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1847064860@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1847064860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1847179151
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -594,6 +594,24 @@ To install the package `yarnInstallHook` uses both `npm` and `yarn` to cleanup p
> [...]
> +The above works well with `yarn` version 1. However, `yarn-berry` introduced a new version of lockfiles, which will not work with classic `yarn`. To still be able to use `fetchYarnDeps` with `yarn-berry`, you will need to supply the source folder containing the `yarn.lock`  and the corresponding project files, and the version of the lockfile:
> +
> +```nix
> +yarnOfflineCache = fetchYarnDeps {
> +    src = "${src}/web";
> +    yarnVersion = 3;
> +    hash = "...";
> +  };

OK great I'm glad you cracked it. I'll leave to you the decision of whether to change the `fetchYarnDeps` signature now or later. An intermediate option is to support both signatures at the moment, and create a tracking issue that will recommend all maintainers to manually switch to the new signature. When all Nixpkgs usages have transitioned, we can throw an error if `yarnLock` argument is used, to spread the change in usages outside Nixpkgs.
