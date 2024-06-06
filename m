From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm.fetchDeps: error if lockfile version has a mismatch
Date: Thu, 06 Jun 2024 13:38:52 +0000
Message-ID: <317739.rc1629567690@nixpkgs.nixlore.dev>
In-Reply-To: <317739.patch.7a1cd1fcf17e@nixpkgs.nixlore.dev>
References: <317739@nixpkgs.nixlore.dev> <317739.patch.7a1cd1fcf17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317739#discussion_r1629567690
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
> @@ -36,15 +36,25 @@
> [...]
> +          if [[ ''${lockfileVersion:0:1} -gt ${lib.versions.major pnpm.version} ]]; then
> +            echo "ERROR: lockfileVersion in pnpm-lock.yaml is to new for the provided pnpm version ${lib.versions.major pnpm.version}!"
> +            exit 1
> +          fi
> +
> +          # Don't force us to use an older version of pnpm. A newer version probably generates another FOD though.
> +          jq --sort-keys "del(.. | .packageManager?)" package.json | sponge package.json
> +

In a similar vein as Python `relaxDepsHook`, this should probably be a flag that's off by default.
