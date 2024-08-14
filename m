From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Wed, 14 Aug 2024 05:17:15 +0000
Message-ID: <328544.rc1716321866@nixpkgs.nixlore.dev>
In-Reply-To: <328544.patch.7783e118afc7@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.patch.7783e118afc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1716321866
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh
> @@ -0,0 +1,82 @@
> [...]
> +        elif $typ == "list" then .man | join("\n")
> +        elif $typ == "null" then empty
> +        else "invalid type " + $typ | halt_error end' "package.json")
> +
> +    local -r nodeModulesPath="$packageOut/node_modules"
> +
> +    if [ ! -d "$nodeModulesPath" ]; then
> +        if [ -z "${dontYarnPrune-}" ]; then

`dontYarnInstall`?
