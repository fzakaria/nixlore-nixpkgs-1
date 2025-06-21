From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 21 Jun 2025 19:38:37 +0000
Message-ID: <416148.rc2160131677@nixpkgs.nixlore.dev>
In-Reply-To: <416148.patch.d3676c73e5b7@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.patch.d3676c73e5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2160131677
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  npmDepsHash = "sha256-fi4e79Bk1LC/LizBJ+EhCjDzLR5ZocgVyWbSXsEJKdw=";
> +  nativeBuildInputs = [ esbuild ];
> +  # fix the dependency on google fonts
> +  patches = [ ./dep.patch ];
> +  buildPhase = ''
> +    runHook preBuild
> +    npx drizzle-kit generate --dialect sqlite --schema ./server/db/schemas/ --out init
> +    npm run build

I think `npm run build` is the default build, therefore it may be goo to move your custom command (`npx drizzle-kit... `) in a `preBuild` step ?
