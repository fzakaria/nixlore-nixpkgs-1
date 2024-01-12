From: "lcscosta" <lcscosta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Fri, 12 Jan 2024 00:01:48 +0000
Message-ID: <271493.rc1449557802@nixpkgs.nixlore.dev>
In-Reply-To: <271493.rc1449466698@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev> <271493.rc1449466698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#discussion_r1449557802
X-GitHub-Login: lcscosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      cacert
> +    ];
> +
> +    installPhase = ''
> +      export HOME=$(mktemp -d)
> +      pnpm config set store-dir $out
> +      # use --frozen-lockfile to avoid checking git deps
> +      pnpm install --frozen-lockfile

This lock file refer to the `pnpm-lock.yaml` that is in the fetched Github repository.
