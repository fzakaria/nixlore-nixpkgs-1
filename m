From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Mon, 10 Jun 2024 10:10:27 +0000
Message-ID: <318015.rc1632999685@nixpkgs.nixlore.dev>
In-Reply-To: <318015.rc1632438476@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev> <318015.rc1632438476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1632999685
X-GitHub-Login: SuperSandro2000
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

or a pattern like node_modules/*/bin. They seem to be all over the place...
