From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sharkey wip (dont merge yet)
Date: Tue, 28 May 2024 16:31:06 +0000
Message-ID: <296697.rc1617595593@nixpkgs.nixlore.dev>
In-Reply-To: <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev> <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697#discussion_r1617595593
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +    pnpm config set store-dir "$STORE_PATH"
> +    pnpm install --offline --frozen-lockfile --ignore-script
> +    patchShebangs node_modules/{*,.*}
> +
> +    (
> +      cd node_modules/.pnpm/node_modules/v-code-diff
> +      node scripts/postinstall.js
> +    )

`re2` and `sharp` also need install scripts to run. They use `node-gyp`, so we need to set the node path or else it'll try to fetch headers from `nodejs.org`.

Without them, the build succeeds but we get runtime errors as the binaries can't be loaded (so, the package won't actually work).

```suggestion
    )
    
    export npm_config_nodedir=${nodePackages.nodejs}
    
    (
      cd node_modules/.pnpm/node_modules/re2
      pnpm run rebuild
    )
    (
      cd node_modules/.pnpm/node_modules/sharp
      pnpm run install
    )
```
