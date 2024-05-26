From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 26 May 2024 05:35:23 +0000
Message-ID: <290715.c2132073016@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2132073016
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW I had a little bit of progress with `bash-language-server` - the problem was that I pulled an old git tag of it (haven't checked what `nix-init` was defaulting to). I pushed my progress into the last commit of this branch, which is based upon the branch of this PR:

https://github.com/doronbehar/nixpkgs/commits/pkg/bash-language-server--pnpm.fetchDeps

Still though, I ran into weird errors with all kinds of dependencies like `husky`, `cross-env` and `rollup` not found, and I don't understand why `pnpm.fetchDeps` didn't pull them. I sort of managed to make `npmInstallHook` pretend these executables exist, and eventually the build finished, but it produced an executable that fails with:
```
node:internal/modules/cjs/loader:1146
  throw err;
  ^

Error: Cannot find module 'vscode-languageserver/node'
Require stack:
- /nix/store/91pbbmjkjn2jqmbfd2yqky84fcan2g35-bash-language-server-5.3.3/lib/node_modules/bash-language-server/out/cli.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1143:15)
    at Module._load (node:internal/modules/cjs/loader:984:27)
    at Module.require (node:internal/modules/cjs/loader:1231:19)
    at require (node:internal/modules/helpers:179:18)
    at Object.<anonymous> (/nix/store/91pbbmjkjn2jqmbfd2yqky84fcan2g35-bash-language-server-5.3.3/lib/node_modules/bash-language-server/out/cli.js:15:13)
    at Module._compile (node:internal/modules/cjs/loader:1369:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1427:10)
    at Module.load (node:internal/modules/cjs/loader:1206:32)
    at Module._load (node:internal/modules/cjs/loader:1022:12)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:135:12) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/91pbbmjkjn2jqmbfd2yqky84fcan2g35-bash-language-server-5.3.3/lib/node_modules/bash-language-server/out/cli.js'
  ]
}

Node.js v20.12.2
```
And it is also peculiar because the project does include this `vscode-languageserver/node` dependency.
