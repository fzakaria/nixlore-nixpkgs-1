From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Wed, 04 Sep 2024 08:07:07 +0000
Message-ID: <328544.rc1743267005@nixpkgs.nixlore.dev>
In-Reply-To: <328544.rc1739993868@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev> <328544.rc1739993868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#discussion_r1743267005
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh b/pkgs/build-support/node/fetch-yarn-deps/yarn-install-hook.sh
> @@ -0,0 +1,76 @@
> [...]
> +        --non-interactive \
> +        --offline
> +
> +    mkdir -p "$packageOut"
> +    tar -xzf "$TMPDIR/package-dist.tgz" \
> +        -C "$packageOut" \
> +        --strip-components 1 \
> +        package/

> `--filename` does not accept the common `-`, but passing `/dev/stdout` does work.
> 
> This ends up creating a corrupted file because yarn still prints other logs to stdout, so I needed to add the `--silent` flag.

Hmm I worry that it is not that platform independent... We should be sure that at least on Darwin it works. A nixpkgs-review report from Darwin will be great...
