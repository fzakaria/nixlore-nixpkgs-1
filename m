From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker{,-noserver}: init at 3.4.0
Date: Thu, 10 Jul 2025 12:25:46 +0000
Message-ID: <412710.rc2197582938@nixpkgs.nixlore.dev>
In-Reply-To: <412710.rc2196295817@nixpkgs.nixlore.dev>
References: <412710@nixpkgs.nixlore.dev> <412710.rc2196295817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412710#discussion_r2197582938
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +      bun
> +      nodejs-slim_latest
> +    ];
> +    configurePhase = ''
> +      runHook preConfigure
> +      bun install --no-progress --frozen-lockfile
> +      substituteInPlace node_modules/.bin/{vite,tsc} \
> +        --replace-fail "/usr/bin/env node" "${nodejs-slim_latest}/bin/node"

Neat, which one? I'm not familiar with bun and I'd love to learn, is there a existing builder that applies?
