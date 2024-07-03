From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Wed, 03 Jul 2024 16:55:09 +0000
Message-ID: <318015.rc1664494302@nixpkgs.nixlore.dev>
In-Reply-To: <318015.rc1632438476@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev> <318015.rc1632438476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1664494302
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

Similarly to my comment to @viraptor [here](https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1664011235), I think it should be out of scope for this PR to remove that `patchShebangs` command, since this is also the behavior of all of these packages before this PR.

This also helps me [demonstrate in the little `diff --recursive` shell loop below](https://github.com/NixOS/nixpkgs/pull/318015#issuecomment-2206765706) how the packages barely change due to this PR. I still kept the TODO comment near there though - maybe someone will be bothered by this in the future and provide a clean solution.
