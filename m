From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Sun, 21 Jul 2024 07:45:38 +0000
Message-ID: <328544.rc1685672539@nixpkgs.nixlore.dev>
In-Reply-To: <328544.patch.7783e118afc7@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.patch.7783e118afc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1685672539
X-GitHub-Login: doronbehar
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

Could you explain these conditionals?

1. Wouldn't the commands below fail more informatively if the node_modules directory wouldn't exist and you wouldn't silently don't do anything in that case?
2. `dontYarnPrune` is not documented, and after reading the comment it seems confusing to me - we have `dontYarnInstall` already which achieves the same behavior.
