From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sharkey wip (dont merge yet)
Date: Tue, 28 May 2024 15:53:05 +0000
Message-ID: <296697.rc1617546739@nixpkgs.nixlore.dev>
In-Reply-To: <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev> <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697#discussion_r1617546739
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +    pnpm config set store-dir "$STORE_PATH"
> +    pnpm install --offline --frozen-lockfile --ignore-script
> +    patchShebangs node_modules/{*,.*}
> +
> +    (
> +      cd node_modules/.pnpm/node_modules/v-code-diff
> +      node scripts/postinstall.js

This file is named `postinstall.cjs`, and it needs to have the correct extension to run.

It seems clearer to just run their `postinstall` script, which does actually just run this file.

```suggestion
      pnpm run postinstall
```
