From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.cbmp: init at 1.1.1
Date: Wed, 29 May 2024 10:10:29 +0000
Message-ID: <261224.c2137048326@nixpkgs.nixlore.dev>
In-Reply-To: <261224@nixpkgs.nixlore.dev>
References: <261224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261224#issuecomment-2137048326
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And also, the package fails to build, you're missing
```nix
nativeBuildInputs = [pkgs.makeWrapper];
```
from the override, which if I add, I arrive at the same error I got while trying to package this in my own repo:
```js
node:internal/modules/cjs/loader:1143
  const err = new Error(message);
              ^

Error: Cannot find module '@resvg/resvg-js-linux-x64-gnu'
Require stack:
- /nix/store/03bhxalgkribmyb96wrh2vssvqqzpqi3-cbmp-1.1.1/lib/node_modules/cbmp/node_modules/@resvg/resvg-js/js-binding.js
- /nix/store/03bhxalgkribmyb96wrh2vssvqqzpqi3-cbmp-1.1.1/lib/node_modules/cbmp/node_modules/@resvg/resvg-js/index.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1143:15)
    at Module._load (node:internal/modules/cjs/loader:984:27)
    at Module.require (node:internal/modules/cjs/loader:1231:19)
    at require (node:internal/modules/helpers:179:18)
    at Object.<anonymous> (/nix/store/03bhxalgkribmyb96wrh2vssvqqzpqi3-cbmp-1.1.1/lib/node_modules/cbmp/node_modules/@resvg/resvg-js/js-binding.js:1:3488)
    at Module._compile (node:internal/modules/cjs/loader:1369:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1427:10)
    at Module.load (node:internal/modules/cjs/loader:1206:32)
    at Module._load (node:internal/modules/cjs/loader:1022:12)
    at Module.require (node:internal/modules/cjs/loader:1231:19) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/03bhxalgkribmyb96wrh2vssvqqzpqi3-cbmp-1.1.1/lib/node_modules/cbmp/node_modules/@resvg/resvg-js/js-binding.js',
    '/nix/store/03bhxalgkribmyb96wrh2vssvqqzpqi3-cbmp-1.1.1/lib/node_modules/cbmp/node_modules/@resvg/resvg-js/index.js'
  ]
}

Node.js v20.12.2
```
