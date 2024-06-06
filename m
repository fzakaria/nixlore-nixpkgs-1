From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: init at 37.393.0
Date: Thu, 06 Jun 2024 15:30:30 +0000
Message-ID: <317764.rc1629758849@nixpkgs.nixlore.dev>
In-Reply-To: <317764.rc1629669035@nixpkgs.nixlore.dev>
References: <317764@nixpkgs.nixlore.dev> <317764.rc1629669035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317764#discussion_r1629758849
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    pnpm build
> +
> +    rm -r node_modules
> +    pnpm install --prod --offline --ignore-scripts

I used `pnpm install` because `pnpm prune --prod` failed, but I think I forgot to add `--ignore-scripts`.
