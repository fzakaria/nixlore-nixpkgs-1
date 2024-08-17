From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Sat, 17 Aug 2024 18:13:32 +0000
Message-ID: <328544.rc1720813596@nixpkgs.nixlore.dev>
In-Reply-To: <328544.rc1716322005@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.rc1716322005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1720813596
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

I don't like this, I've personally never seen a hook that cannot be disabled like this.
Also other yarn hooks follow the same nomenclature dontYarn{Configure,Build}, I don't see how any name other than `dontYarnInstall` would make sense.

The name `dontYarnPrune` was chosen to follow `dontNpmPrune`.

I think we're talking about the same thing on two threads :smiley:
