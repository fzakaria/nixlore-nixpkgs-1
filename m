From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statping-ng: init at 0.92.0
Date: Sun, 09 Mar 2025 13:10:32 +0000
Message-ID: <371906.c2708849313@nixpkgs.nixlore.dev>
In-Reply-To: <371906@nixpkgs.nixlore.dev>
References: <371906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371906#issuecomment-2708849313
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I checkout this branch, I get this error when building:
>
> ```
> Running phase: buildPhase
> [webpack-cli] Failed to load '/build/source/frontend/webpack.config.js' config
> [webpack-cli] Error: Cannot find module 'webpack'
> Require stack:
> - /build/source/frontend/config/webpack.config.prod.js
> - /build/source/frontend/webpack.config.js
> - /nix/store/37q963ifg5v5k8r9yn8g165pgp5g6fhs-webpack-cli-5.1.4/lib/node_modules/webpack-cli/lib/webpack-cli.js
> - /nix/store/37q963ifg5v5k8r9yn8g165pgp5g6fhs-webpack-cli-5.1.4/lib/node_modules/webpack-cli/lib/bootstrap.js
> - /nix/store/37q963ifg5v5k8r9yn8g165pgp5g6fhs-webpack-cli-5.1.4/lib/node_modules/webpack-cli/bin/cli.js
>     at Function._resolveFilename (node:internal/modules/cjs/loader:1249:15)
>     at Function._load (node:internal/modules/cjs/loader:1075:27)
>     at TracingChannel.traceSync (node:diagnostics_channel:315:14)
>     at wrapModuleLoad (node:internal/modules/cjs/loader:218:24)
>     at Module.require (node:internal/modules/cjs/loader:1340:12)
>     at require (node:internal/modules/helpers:141:16)
>     at Object.<anonymous> (/build/source/frontend/config/webpack.config.prod.js:3:34)
>     at Module._compile (node:internal/modules/cjs/loader:1546:14)
>     at Object..js (node:internal/modules/cjs/loader:1689:10)
>     at Module.load (node:internal/modules/cjs/loader:1318:32) {
>   code: 'MODULE_NOT_FOUND',
>   requireStack: [
>     '/build/source/frontend/config/webpack.config.prod.js',
>     '/build/source/frontend/webpack.config.js',
>     '/nix/store/37q963ifg5v5k8r9yn8g165pgp5g6fhs-webpack-cli-5.1.4/lib/node_modules/webpack-cli/lib/webpack-cli.js',
>     '/nix/store/37q963ifg5v5k8r9yn8g165pgp5g6fhs-webpack-cli-5.1.4/lib/node_modules/webpack-cli/lib/bootstrap.js',
>     '/nix/store/37q963ifg5v5k8r9yn8g165pgp5g6fhs-webpack-cli-5.1.4/lib/node_modules/webpack-cli/bin/cli.js'
>   ]
> }
> error: builder for '/nix/store/023nms1lifgz47i4xl4b72hgprdfrkw0-statping-ng-0.91.0-go-modules.drv' failed with exit code 2;
> ```
thats interesting, it should be using webpack-6.0.1 instead
