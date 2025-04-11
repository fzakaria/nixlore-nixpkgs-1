From: "three" <three@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoarder: don't set phases, don't overwrite fixupPhase, minor cleanups
Date: Fri, 11 Apr 2025 18:12:15 +0000
Message-ID: <397826.c2797697226@nixpkgs.nixlore.dev>
In-Reply-To: <397826@nixpkgs.nixlore.dev>
References: <397826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397826#issuecomment-2797697226
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird I tried running this on my setup with your changes (a8e9780519f7bfb9a9a03781571ff49f5e62324c) and get an error when running the migrations script.

migrate script output
```
$ DATA_DIR=/tmp/hoarder-test /nix/store/gkk8hl31kvr8i2v67ipv7ika2sgpb486-hoarder-0.23.0/lib/hoarder/migrate
node:internal/modules/cjs/loader:1212
  const err = new Error(message);
              ^

Error: Cannot find module '@hoarder/shared/types/bookmarks'
Require stack:
- /nix/store/gkk8hl31kvr8i2v67ipv7ika2sgpb486-hoarder-0.23.0/lib/hoarder/packages/db/schema.ts
- /nix/store/gkk8hl31kvr8i2v67ipv7ika2sgpb486-hoarder-0.23.0/lib/hoarder/packages/db/drizzle.ts
- /nix/store/gkk8hl31kvr8i2v67ipv7ika2sgpb486-hoarder-0.23.0/lib/hoarder/packages/db/migrate.ts
    at Module._resolveFilename (node:internal/modules/cjs/loader:1212:15)
    at a._resolveFilename (/nix/store/gkk8hl31kvr8i2v67ipv7ika2sgpb486-hoarder-0.23.0/lib/hoarder/node_modules/tsx/dist/cjs/index.cjs:1:1729)
    at Module._load (node:internal/modules/cjs/loader:1043:27)
    at Module.require (node:internal/modules/cjs/loader:1298:19)
    at require (node:internal/modules/helpers:182:18)
    at /nix/store/gkk8hl31kvr8i2v67ipv7ika2sgpb486-hoarder-0.23.0/lib/hoarder/packages/db/schema.ts:2:2008
    at Object.<anonymous> (/nix/store/gkk8hl31kvr8i2v67ipv7ika2sgpb486-hoarder-0.23.0/lib/hoarder/packages/db/schema.ts:3:3)
    at Module._compile (node:internal/modules/cjs/loader:1529:14)
    at Object.S (/nix/store/gkk8hl31kvr8i2v67ipv7ika2sgpb486-hoarder-0.23.0/lib/hoarder/node_modules/tsx/dist/cjs/index.cjs:1:1292)
    at Module.load (node:internal/modules/cjs/loader:1275:32) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/gkk8hl31kvr8i2v67ipv7ika2sgpb486-hoarder-0.23.0/lib/hoarder/packages/db/schema.ts',
    '/nix/store/gkk8hl31kvr8i2v67ipv7ika2sgpb486-hoarder-0.23.0/lib/hoarder/packages/db/drizzle.ts',
    '/nix/store/gkk8hl31kvr8i2v67ipv7ika2sgpb486-hoarder-0.23.0/lib/hoarder/packages/db/migrate.ts'
  ]
}

Node.js v20.19.0
```
In the docker build the migrations script is [compiled into a single file with ncc](https://github.com/karakeep-app/karakeep/commit/25bef5ff35b8cd33cae9ab83c6f3e304dc906116) which is probably what should happen here. But as it's currently packaged it looks like `pnpm prune` might be deleting some necessary stuff from node_modules.
