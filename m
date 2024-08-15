From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Thu, 15 Aug 2024 15:09:38 +0000
Message-ID: <328544.rc1718543748@nixpkgs.nixlore.dev>
In-Reply-To: <328544.rc1716322005@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.rc1716322005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1718543748
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh
> @@ -0,0 +1,82 @@
> [...]
> +    fi
> +
> +    runHook postInstall
> +
> +    echo "Finished yarnInstallHook"
> +}
> +
> +if [ -z "${dontYarnInstall-}" ] && [ -z "${installPhase-}" ]; then

> Both, they do different things, and there's two flags on purpose.
> 
> Looking at the code might make things more confusing since `dontYarnPrune` skips running `yarn install` and `dontYarnInstall` skips running things which are not `yarn install`.

I'd suggest a different naming:

- Don't check `dontYarnInstall` here - where you set `installPhase`.
- Check `dontYarnInstall` only in the `yarnInstallHook` - where now you check `dontInstallPrune`.

If people will want from some reason to add the `yarnInstallHook` to their `nativeBuildInputs` and not use the hook directly (or not use it at all), they can always override the `installPhase`.
