From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertube: 6.3.3 -> 7.0.1
Date: Thu, 10 Apr 2025 06:56:06 +0000
Message-ID: <377362.c2791743213@nixpkgs.nixlore.dev>
In-Reply-To: <377362@nixpkgs.nixlore.dev>
References: <377362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377362#issuecomment-2791743213
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That seems to fail:
> 
> ```
> resolve-tspaths: changed 757 file(s)
> \\\
> > peertube@7.1.1 build:client
> > bash ./scripts/build/client.sh
> 
> 
> > peertube@7.1.1 build:embed
> > bash ./scripts/build/embed.sh
> 
> 
> > @peertube/player@0.0.0 build
> > rm -rf ./build && ../../../node_modules/.bin/vite build --mode production --config ./vite.config.mjs
> 
> vite v6.0.11 building for production...
> node:events:502
>       throw er; // Unhandled 'error' event
>       ^
> 
> Error: spawn /build/source/client/node_modules/sass-embedded-linux-x64/dart-sass/src/dart ENOENT
>     at ChildProcess._handle.onexit (node:internal/child_process:285:19)
>     at onErrorNT (node:internal/child_process:483:16)
>     at process.processTicksAndRejections (node:internal/process/task_queues:82:21)
> Emitted 'error' event on ChildProcess instance at:
>     at ChildProcess._handle.onexit (node:internal/child_process:291:12)
>     at onErrorNT (node:internal/child_process:483:16)
>     at process.processTicksAndRejections (node:internal/process/task_queues:82:21) {
>   errno: -2,
>   code: 'ENOENT',
>   syscall: 'spawn /build/source/client/node_modules/sass-embedded-linux-x64/dart-sass/src/dart',
>   path: '/build/source/client/node_modules/sass-embedded-linux-x64/dart-sass/src/dart',
>   spawnargs: [
>     '/build/source/client/node_modules/sass-embedded-linux-x64/dart-sass/src/sass.snapshot',
>     '--embedded'
>   ]
> }
> 
> Node.js v20.19.0
> \npm error Lifecycle script `build` failed with error:
> \npm error code 1
> \npm error path /build/source/client/src/standalone/player
> \npm error workspace @peertube/player@0.0.0
> \npm error location /build/source/client/src/standalone/player
> \npm error command failed
> \npm error command sh -c rm -rf ./build && ../../../node_modules/.bin/vite build --mode production --config ./vite.config.mjs
> \\\
> error: builder for '/nix/store/m1f3f65n1z2d8xxpksplhjcpnpwk9wah-peertube-7.1.1.drv' failed with exit code 1
> error: 1 dependencies of derivation '/nix/store/i9rzqhc8m6wgd6133w7cgjniwpwcig09-nginx.conf.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/dwx4xvscj862h2ajpn51l3ww19jwxrl8-peertube.env.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/fijq8wn3zi183z8q07yqzby48frgnhf5-system-path.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/2g4iy1h2gcbldyxdj2qw0rwdwd8bvlph-unit-peertube-init-db.service.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/836z8fiy7i7ai54waqq4gw5jl220zav1-unit-peertube.service.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/z7a7d7xf0x187ym1mqaw3g37gxcn0x8b-nixos-system-machine-24.11.716868.60e405b241ed.drv' failed to build
> ```

Probably im go to create new PR for 7.1.1
