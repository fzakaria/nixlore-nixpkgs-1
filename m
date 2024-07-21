From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Sun, 21 Jul 2024 16:02:47 +0000
Message-ID: <328544.rc1685769581@nixpkgs.nixlore.dev>
In-Reply-To: <328544.rc1685672539@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.rc1685672539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1685769581
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh
> @@ -0,0 +1,82 @@
> [...]
> +        elif $typ == "null" then empty
> +        else "invalid type " + $typ | halt_error end' "package.json")
> +
> +    local -r nodeModulesPath="$packageOut/node_modules"
> +
> +    if [ ! -d "$nodeModulesPath" ]; then
> +        if [ -z "${dontYarnPrune-}" ]; then
> +            # Yarn has a 'prune' command, but it's only a stub that directs you to use install

 

> Could you explain these conditionals?
> 
>     1. Wouldn't the commands below fail more informatively if the node_modules directory wouldn't exist and you wouldn't silently don't do anything in that case?

This is a vestige from npmInstallHook, `npm prune` fails if `node_modules` does not exist AFIK. 
Still, I think it makes sense to keep this as is, `node_modules` should be created by `yarnConfigHook`, in the edge case that `yarnInstallHook` does not see one, I think it would be unexpected for it to create a "new" `node_modules` by itself. 
If there was a `yarn prune` command, I would be using that, and then, this check would be mandatory, is what I'm trying to say.

>     2. `dontYarnPrune` is not documented, and after reading the comment it seems confusing to me - we have `dontYarnInstall` already which achieves the same behavior.

The documentation is [here](https://github.com/NixOS/nixpkgs/pull/328544/files#diff-69c4ba235ab61f76ad80555351e0567178235fce8b8f966ff689e758e1beb771R445), I added it later.

We need both `dontYarnInstall` and `dontYarnPrune` to support packages that incorrectly put runtime dependencies in `devDependencies`. Ideally we wouldn't need `dontYarnPrune`, but I'm not sure we can remove it, so I'm playing it safe.
