From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Tue, 12 Nov 2024 09:34:34 +0000
Message-ID: <355053.rc1837771350@nixpkgs.nixlore.dev>
In-Reply-To: <355053.patch.5e2366d754d1@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.patch.5e2366d754d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1837771350
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/update.sh b/pkgs/tools/admin/pgadmin/update.sh
> @@ -52,56 +47,15 @@ wget -c $url
> [...]
> -printf "Will now convert the v2 lockfile. This will download the npm packages to get the metadata.\n"
> -printf "Please note: This will take some time! For details, see the logfile ${TMPDIR}/update.log\n"
> -yarn-lock-converter -i yarn.lock -o yarn_v1.lock --cache .cache > $TMPDIR/update.log
> -printf "Conversion done\n"
> +export YARN_ENABLE_TELEMETRY=0
> +yarn config set enableGlobalCache false
> +yarn config set cacheFolder cache
> +yarn config set supportedArchitectures --json '{ "os": [ "darwin", "linux" ], "cpu": [ "arm", "arm64", "ia32", "x64" ], "libc": [ "glibc", "musl" ] }'

Hmm maybe we can write write this json file somewhere else, and not write it twice both in Nix format and in json format here?
