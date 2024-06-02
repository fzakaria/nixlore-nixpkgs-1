From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Sun, 02 Jun 2024 14:17:30 +0000
Message-ID: <302759.c2143872566@nixpkgs.nixlore.dev>
In-Reply-To: <302759@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#issuecomment-2143872566
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it build for you? For me it fails with:

```
==== Running npx vite --config vite.sw.config.ts build in /build/source/packages/trace-viewer
The CJS build of Vite's Node API is deprecated. See https://vitejs.dev/guide/troubleshooting.html#vite-cjs-node-api-deprecated for more details.
plugin 'playwright-bundle' uses deprecated 'transform' option. Use 'handler' option instead.
vite v5.2.8 building for production...
✓ 31 modules transformed.
../playwright-core/lib/vite/traceViewer/sw.bundle.js  83.55 kB │ gzip: 29.64 kB
✓ built in 197ms
==== Running node /build/source/utils/generate_injected.js in /build/source
==== Running node /build/source/utils/generate_channels.js in /build/source
==== Running node /build/source/utils/generate_types/index.js in /build/source
Finished npmBuildHook
Running phase: installPhase
cp: missing destination file operand after '/nix/store/vqy4p2hhs85y8y8fpbjiippw1wck66xg-playwright-1.44.0/lib/node_modules'
Try 'cp --help' for more information.
error: builder for '/nix/store/05f2l2srp39hlgzp7zzs0b501axp322x-playwright-1.44.0.drv' failed with exit code 1;
       last 10 log lines:
       > ✓ 31 modules transformed.
       > ../playwright-core/lib/vite/traceViewer/sw.bundle.js  83.55 kB │ gzip: 29.64 kB
       > ✓ built in 197ms
       > ==== Running node /build/source/utils/generate_injected.js in /build/source
       > ==== Running node /build/source/utils/generate_channels.js in /build/source
       > ==== Running node /build/source/utils/generate_types/index.js in /build/source
       > Finished npmBuildHook
       > Running phase: installPhase
       > cp: missing destination file operand after '/nix/store/vqy4p2hhs85y8y8fpbjiippw1wck66xg-playwright-1.44.0/lib/node_modules'
       > Try 'cp --help' for more information.
       For full logs, run 'nix-store -l /nix/store/05f2l2srp39hlgzp7zzs0b501axp322x-playwright-1.44.0.drv'.
```
