From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 21 Jun 2025 19:58:41 +0000
Message-ID: <416148.rc2160135959@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2160131677@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2160131677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2160135959
X-GitHub-Login: jackrosenberg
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

the steps are directly after one another in upsteam's Dockerfile (v1.2.0):
```
RUN npx drizzle-kit generate --dialect sqlite --schema ./server/db/sqlite/schema.ts --out init
RUN npm run build
```
what would preBuild improve/change ?
