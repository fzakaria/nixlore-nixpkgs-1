From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Sat, 17 Aug 2024 19:37:34 +0000
Message-ID: <328544.rc1720823344@nixpkgs.nixlore.dev>
In-Reply-To: <328544.rc1716324883@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.rc1716324883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1720823344
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -439,9 +438,15 @@ This script by default runs `yarn --offline build`, and it relies upon the proje
>  - `yarnBuildScript`: Sets a different `yarn --offline` subcommand (defaults to `build`).
>  - `yarnBuildFlags`: Single string list of additional flags to pass the above command, or a Nix list of such additional flags.
>  
> +#### `yarnInstallHook` arguments {#javascript-yarninstallhook}
> +
> +To install the package `yarnInstallHook` uses both `npm` and `yarn` to cleanup project files and dependencies. To disable this phase, you can set `dontYarnInstall = true` or override the `installPhase`. Below is a list of additional `mkDerivation` arguments read by this hook:
> +
> +- `dontYarnPrune`: Disables the removal of devDependencies from `node_modules` before installation.

> > What if we'd rename the `dontYarnPrune` variable to `yarnIncludeDevDeps`? This way you'd be more aligned with upstream's terminology.
> 
> That sound alright, maybe even even `yarnKeepDevDeps`, since they will always be installed, and then optionally removed?

Sounds even better.
