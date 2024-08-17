From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Sat, 17 Aug 2024 19:19:01 +0000
Message-ID: <328544.rc1720821294@nixpkgs.nixlore.dev>
In-Reply-To: <328544.rc1716324883@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.rc1716324883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1720821294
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

> I think we're talking about the same thing on two threads 😃

Correct :).

> Npm has a command called `prune`: [docs.npmjs.com/cli/v10/commands/npm-prune](https://docs.npmjs.com/cli/v10/commands/npm-prune)
> 
> In Yarn, the functionality of this command is bundled in the `install` command. You can see this in the first link "The prune command isn’t necessary. yarn install will prune extraneous packages.", meaning the functionality of a `prune` command is bundled in the `install` command.

OK I see that now. I missed that text when I opened the link last time.

> I think my usage of `yarn install --production=true` is the closes possible to what `yarn prune` would do,

Hmm OK I see. After testing building `postlight-master` with and without `dontYarnPrune` set and I see a difference that can be explained by the `--production=true` flag, and I _am_ convinced that we should run `yarn install --production=true` to reduce the amount of files in the `node_modules` directory.

What if we'd rename the `dontYarnPrune` variable to `yarnIncludeDevDeps`? This way you'd be more aligned with upstream's terminology.
