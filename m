From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Mon, 18 Nov 2024 19:28:30 +0000
Message-ID: <355053.rc1847136750@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1847064860@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1847064860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1847136750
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

> Ok, I gave it a try, but this is actually harder than I thought. The reason is, that the `yarnLock` file is a _singular_ file in the nixstore, completely independent of the project folder. `yarn-berry` needs both files (it actually wants the project folder, but these two files suffice), but we cannot deduce the project folder from a yarn lockfile which is just a store path. We _need_ a directory (or a separate `packageJson` argument)

Oh I think I have a guess what's going here - you were testing changes to the `berry_{3,4}` attributes at `tests/default.nix`? There, a raw file / directory is currently used (e.g `src = ./berry_3`) - Nix puts that file in the store as is, but in the case of regular packages that have a single `src`, that shouldn't happen. Could you push what you did and I'll try to debug that?
