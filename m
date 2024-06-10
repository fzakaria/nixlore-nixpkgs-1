From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Mon, 10 Jun 2024 06:49:31 +0000
Message-ID: <318015.rc1632666416@nixpkgs.nixlore.dev>
In-Reply-To: <318015.rc1632439102@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev> <318015.rc1632439102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#discussion_r1632666416
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-build-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-build-hook.sh
> @@ -0,0 +1,15 @@
> +yarnBuildHook() {
> +    runHook preBuild
> +    echo "Executing yarnBuildHook"
> +
> +    # https://stackoverflow.com/a/69699772/4935114
> +    # TODO: Support more yarn arguments
> +    env NODE_OPTIONS=--openssl-legacy-provider yarn --offline build

> Should we set NODE_OPTIONS globally? Isn't that specific to some packages?

Yes I guess you are right.. for sure in anycase it is worth trying out to build all packages without this flag.
