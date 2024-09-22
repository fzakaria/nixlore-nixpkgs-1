From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-desktop: optimize darwin closure size
Date: Sun, 22 Sep 2024 04:00:28 +0000
Message-ID: <340860.c2365451995@nixpkgs.nixlore.dev>
In-Reply-To: <340860@nixpkgs.nixlore.dev>
References: <340860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340860#issuecomment-2365451995
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to build on aarch64-darwin?
```log
$ nix build -f . cinny-unwrapped --arg 'config' '{ permittedInsecurePackages = [ "cinny-4.1.0" "cinny-unwrapped-4.1.0" ]; }'
cinny-unwrapped> npm error gyp info spawn make
cinny-unwrapped> npm error gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
cinny-unwrapped> npm error In file included from ../src/backend/Backend.cc:1:
cinny-unwrapped> npm error ../src/backend/Backend.h:60:14: warning: private field 'backend' is not used [-Wunused-private-field]
cinny-unwrapped> npm error     Backend* backend;
cinny-unwrapped> npm error              ^
cinny-unwrapped> npm error 1 warning generated.
cinny-unwrapped> npm error In file included from ../src/CanvasPattern.cc:6:
cinny-unwrapped> npm error ../src/Image.h:18:10: fatal error: 'gif_lib.h' file not found
cinny-unwrapped> npm error #include <gif_lib.h>
cinny-unwrapped> npm error          ^~~~~~~~~~~
cinny-unwrapped> npm error 1 error generated.
cinny-unwrapped> npm error make: *** [canvas.target.mk:159: Release/obj.target/canvas/src/CanvasPattern.o] Error 1
cinny-unwrapped> npm error gyp ERR! build error
cinny-unwrapped> npm error gyp ERR! stack Error: `make` failed with exit code: 2
cinny-unwrapped> npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/iikbj8fwd3msxvh747v22b0gpf1rckww-nodejs-20.16.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:209:23)
cinny-unwrapped> npm error gyp ERR! System Darwin 23.6.0
cinny-unwrapped> npm error gyp ERR! command "/nix/store/iikbj8fwd3msxvh747v22b0gpf1rckww-nodejs-20.16.0/bin/node" "/nix/store/iikbj8fwd3msxvh747v22b0gpf1rckww-nodejs-20.16.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "build" "--fallback-to-build" "--update-binary" "--module=/private/tmp/nix-build-cinny-unwrapped-4.1.0.drv-0/source/node_modules/canvas/build/Release/canvas.node" "--module_name=canvas" "--module_path=/private/tmp/nix-build-cinny-unwrapped-4.1.0.drv-0/source/node_modules/canvas/build/Release" "--napi_version=9" "--node_abi_napi=napi" "--napi_build_version=0" "--node_napi_label=node-v115"
cinny-unwrapped> npm error gyp ERR! cwd /private/tmp/nix-build-cinny-unwrapped-4.1.0.drv-0/source/node_modules/canvas
cinny-unwrapped> npm error gyp ERR! node -v v20.16.0
cinny-unwrapped> npm error gyp ERR! node-gyp -v v10.1.0
cinny-unwrapped> npm error gyp ERR! not ok
cinny-unwrapped> npm error node-pre-gyp ERR! build error
cinny-unwrapped> npm error node-pre-gyp ERR! stack Error: Failed to execute '/nix/store/iikbj8fwd3msxvh747v22b0gpf1rckww-nodejs-20.16.0/bin/node /nix/store/iikbj8fwd3msxvh747v22b0gpf1rckww-nodejs-20.16.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/private/tmp/nix-build-cinny-unwrapped-4.1.0.drv-0/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/private/tmp/nix-build-cinny-unwrapped-4.1.0.drv-0/source/node_modules/canvas/build/Release --napi_version=9 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v115' (1)
cinny-unwrapped> npm error node-pre-gyp ERR! stack     at ChildProcess.<anonymous> (/private/tmp/nix-build-cinny-unwrapped-4.1.0.drv-0/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
cinny-unwrapped> npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:519:28)
cinny-unwrapped> npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1105:16)
cinny-unwrapped> npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:305:5)
cinny-unwrapped> npm error node-pre-gyp ERR! System Darwin 23.6.0
cinny-unwrapped> npm error node-pre-gyp ERR! command "/nix/store/iikbj8fwd3msxvh747v22b0gpf1rckww-nodejs-20.16.0/bin/node" "/private/tmp/nix-build-cinny-unwrapped-4.1.0.drv-0/source/node_modules/.bin/node-pre-gyp" "install" "--fallback-to-build" "--update-binary"
cinny-unwrapped> npm error node-pre-gyp ERR! cwd /private/tmp/nix-build-cinny-unwrapped-4.1.0.drv-0/source/node_modules/canvas
cinny-unwrapped> npm error node-pre-gyp ERR! node -v v20.16.0
cinny-unwrapped> npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
cinny-unwrapped> npm error node-pre-gyp ERR! not ok
```
[cinny-unwrapped.log](https://github.com/user-attachments/files/17088189/cinny-unwrapped.log)
