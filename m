From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Thu, 15 Aug 2024 13:01:07 +0000
Message-ID: <328544.rc1718373970@nixpkgs.nixlore.dev>
In-Reply-To: <328544.rc1716322005@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.rc1716322005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1718373970
X-GitHub-Login: lelgenio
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

Both, they do different things, and there's two flags on purpose.

Looking at the code might make things more confusing since `dontYarnPrune` skips running `yarn install` and `dontYarnInstall` skips running things which are not `yarn install`.

It might be better to think of the abstraction that's being created here:

- `yarnInstallHook` cleans up devDependencies, installs executables and man pages.
- Don't want to run any of that? `dontYarnInstall = true`
- Don't want to remove devDependencies, but otherwise run the normal installation? `dontYarnPrune = true`
