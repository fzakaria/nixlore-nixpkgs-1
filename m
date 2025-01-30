From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma,prisma-engines: 6.0.1 -> 6.3.0
Date: Thu, 30 Jan 2025 18:42:59 +0000
Message-ID: <376285.c2625294965@nixpkgs.nixlore.dev>
In-Reply-To: <376285@nixpkgs.nixlore.dev>
References: <376285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376285#issuecomment-2625294965
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But, unfortunately, test still fail with the same `MODULE_NOT_FOUND @prisma/engines-version` error. Not sure how to fix it.
>
> The package itself is working correctly though.

The package itself is broken as well, as far as I can see:
```
$ ./result/bin/prisma --version
node:internal/modules/cjs/loader:1252
  throw err;
  ^

Error: Cannot find module '@prisma/engines-version'
Require stack:
- /nix/store/ag0b74n1iz6hwf52r9mbn17xkclq6qb0-prisma-6.3.0/lib/prisma/packages/engines/dist/index.js
- /nix/store/ag0b74n1iz6hwf52r9mbn17xkclq6qb0-prisma-6.3.0/lib/prisma/packages/cli/build/index.js
    at Function._resolveFilename (node:internal/modules/cjs/loader:1249:15)
    at Function._load (node:internal/modules/cjs/loader:1075:27)
    at TracingChannel.traceSync (node:diagnostics_channel:322:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:219:24)
    at Module.require (node:internal/modules/cjs/loader:1340:12)
    at require (node:internal/modules/helpers:138:16)
    at Object.<anonymous> (/nix/store/ag0b74n1iz6hwf52r9mbn17xkclq6qb0-prisma-6.3.0/lib/prisma/packages/engines/dist/index.js:41:30)
    at Module._compile (node:internal/modules/cjs/loader:1565:14)
    at Object..js (node:internal/modules/cjs/loader:1708:10)
    at Module.load (node:internal/modules/cjs/loader:1318:32) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/ag0b74n1iz6hwf52r9mbn17xkclq6qb0-prisma-6.3.0/lib/prisma/packages/engines/dist/index.js',
    '/nix/store/ag0b74n1iz6hwf52r9mbn17xkclq6qb0-prisma-6.3.0/lib/prisma/packages/cli/build/index.js'
  ]
}
```
