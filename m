From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Mon, 10 Jun 2024 11:33:30 +0000
Message-ID: <318015.rc1633096548@nixpkgs.nixlore.dev>
In-Reply-To: <318015.rc1632438476@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev> <318015.rc1632438476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1633096548
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-config-hook.sh
> @@ -0,0 +1,22 @@
> [...]
> +    # TODO: Maybe support other shell variables such as $yarnOfflineCache?
> +    yarn config --offline set yarn-offline-mirror $offlineCache
> +    fixup-yarn-lock yarn.lock
> +    yarn install \
> +        --offline --frozen-lockfile \
> +        --force --production=false \
> +        --ignore-engines --ignore-scripts
> +    patchShebangs node_modules

> or a pattern like node_modules/*/bin. They seem to be all over the place...

It's worth checking in anycase whether this `patchShebangs` is really needed. I'll run a `nixpkgs-review` on a strong machine with and without it when I finish iterating all packages.
