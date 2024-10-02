From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump elmPackages
Date: Wed, 02 Oct 2024 08:40:28 +0000
Message-ID: <344866.c2387932212@nixpkgs.nixlore.dev>
In-Reply-To: <344866@nixpkgs.nixlore.dev>
References: <344866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344866#issuecomment-2387932212
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the binary still fails to run because we need to also patch up `rollup`:
```
❯ /nix/store/mbbvs7bg3n90gj0fva1zxx5fp70fc9lq-elm-land-0.20.1/bin/elm-land 
/nix/store/mbbvs7bg3n90gj0fva1zxx5fp70fc9lq-elm-land-0.20.1/lib/node_modules/elm-land/node_modules/rollup/dist/native.js:59
		throw new Error(
		      ^

Error: Cannot find module @rollup/rollup-linux-x64-gnu. npm has a bug related to optional dependencies (https://github.com/npm/cli/issues/4828). Please try `npm i` again after removing both package-lock.json and node_modules directory.
    at requireWithFriendlyError (/nix/store/mbbvs7bg3n90gj0fva1zxx5fp70fc9lq-elm-land-0.20.1/lib/node_modules/elm-land/node_modules/rollup/dist/native.js:59:9)
    at Object.<anonymous> (/nix/store/mbbvs7bg3n90gj0fva1zxx5fp70fc9lq-elm-land-0.20.1/lib/node_modules/elm-land/node_modules/rollup/dist/native.js:68:76)
    ... 3 lines matching cause stack trace ...
    at Module._load (node:internal/modules/cjs/loader:1104:12)
    at cjsLoader (node:internal/modules/esm/translators:346:17)
    at ModuleWrap.<anonymous> (node:internal/modules/esm/translators:286:7)
    at ModuleJob.run (node:internal/modules/esm/module_job:234:25)
    at async ModuleLoader.import (node:internal/modules/esm/loader:473:24) {
  [cause]: Error: Cannot find module '@rollup/rollup-linux-x64-gnu'
  Require stack:
  - /nix/store/mbbvs7bg3n90gj0fva1zxx5fp70fc9lq-elm-land-0.20.1/lib/node_modules/elm-land/node_modules/rollup/dist/native.js
      at Module._resolveFilename (node:internal/modules/cjs/loader:1225:15)
      at Module._load (node:internal/modules/cjs/loader:1051:27)
      at Module.require (node:internal/modules/cjs/loader:1311:19)
      at require (node:internal/modules/helpers:179:18)
      at requireWithFriendlyError (/nix/store/mbbvs7bg3n90gj0fva1zxx5fp70fc9lq-elm-land-0.20.1/lib/node_modules/elm-land/node_modules/rollup/dist/native.js:41:10)
      at Object.<anonymous> (/nix/store/mbbvs7bg3n90gj0fva1zxx5fp70fc9lq-elm-land-0.20.1/lib/node_modules/elm-land/node_modules/rollup/dist/native.js:68:76)
      at Module._compile (node:internal/modules/cjs/loader:1469:14)
      at Module._extensions..js (node:internal/modules/cjs/loader:1548:10)
      at Module.load (node:internal/modules/cjs/loader:1288:32)
      at Module._load (node:internal/modules/cjs/loader:1104:12) {
    code: 'MODULE_NOT_FOUND',
    requireStack: [
      '/nix/store/mbbvs7bg3n90gj0fva1zxx5fp70fc9lq-elm-land-0.20.1/lib/node_modules/elm-land/node_modules/rollup/dist/native.js'
    ]
  }
}

Node.js v20.17.0
```
