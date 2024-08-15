From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Thu, 15 Aug 2024 15:02:58 +0000
Message-ID: <328544.rc1718535642@nixpkgs.nixlore.dev>
In-Reply-To: <328544.rc1716324883@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.rc1716324883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1718535642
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

What confuses me is only the terminology you use for the different `dontYarn*` variables, and not the logic you implement. 

> > It'd also be nice to find a single example where this argument is needed, and explain like that why is that.
> 
> I'm not sure what you mean here. Is it:

Indeed my phrasing wasn't clear. What I meant was: Give me 1 example for a package that needs to set `dontYarnPrune = true`, and show me how the `yarn install` command fails - with which errors, and maybe I'll get convinced that it'd be more correct to disable that `yarn install` command with a variable named `dontYarnPrune`, and not `dontYarnInstall`. Both of your A & B arguments you gave are very convincing, but still don't convince me that the naming is good.

> Here ya go:
> [classic.yarnpkg.com/en/docs/cli/prune](https://classic.yarnpkg.com/en/docs/cli/prune)
> [classic.yarnpkg.com/en/docs/cli/install#toc-yarn-install-production-true-false](https://classic.yarnpkg.com/en/docs/cli/install#toc-yarn-install-production-true-false)

Again, your shell code links the shell variable `dontYarnPrune` to the command `yarn install`. Hence I seek to find a connection / relation between the functionality of the `yarn install` command, and the word "prune". The 1st link is not the documentation of the command `yarn install` which you use right after the `dontYarnPrune` check, and the 2nd link doesn't mention the word prune.
