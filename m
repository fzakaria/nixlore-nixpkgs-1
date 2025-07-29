From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umami: init at 2.19.0; nixos/umami: init
Date: Tue, 29 Jul 2025 14:42:40 +0000
Message-ID: <380249.rc2240097587@nixpkgs.nixlore.dev>
In-Reply-To: <380249.rc2240080450@nixpkgs.nixlore.dev>
References: <380249@nixpkgs.nixlore.dev> <380249.rc2240080450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380249#discussion_r2240097587
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +    mkdir -p $out/node_modules/.bin
> +    cp node_modules/.bin/prisma $out/node_modules/.bin
> +    cp -a node_modules/prisma $out/node_modules
> +    cp -a node_modules/.pnpm/@prisma* $out/node_modules/.pnpm
> +    cp -a node_modules/.pnpm/prisma* $out/node_modules/.pnpm
> +    # remove broken symlinks (some dependencies that are not relevant for running migrations)
> +    find $out/node_modules/.pnpm/@prisma* -xtype l -exec rm {} \;
> +    find $out/node_modules/.pnpm/prisma* -xtype l -exec rm {} \;

I did that.
