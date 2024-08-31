From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Sat, 31 Aug 2024 21:12:20 +0000
Message-ID: <328544.rc1739920720@nixpkgs.nixlore.dev>
In-Reply-To: <328544.patch.7783e118afc7@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.patch.7783e118afc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1739920720
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh
> @@ -0,0 +1,68 @@
> [...]
> +        --non-interactive \
> +        --offline
> +
> +    mkdir -p "$packageOut"
> +    tar -xzf "$TMPDIR/$packageName.dist.tgz" \
> +        -C "$packageOut" \
> +        --strip-components 1 \
> +        package/

Yea indeed this is a bit weird.. Isn't that doing what `cp -r node_modules` does below?
