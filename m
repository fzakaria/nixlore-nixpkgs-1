From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin/jellyfin-web: 10.8.13 -> 10.9.1
Date: Sun, 12 May 2024 12:19:15 +0000
Message-ID: <310932.c2106228142@nixpkgs.nixlore.dev>
In-Reply-To: <310932@nixpkgs.nixlore.dev>
References: <310932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310932#issuecomment-2106228142
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now builds fine on `aarch64-darwin` but fails on `x86_64-darwin`:
```
npm ERR! gyp info it worked if it ends with ok
npm ERR! gyp info using node-gyp@10.0.1
npm ERR! gyp info using node@20.12.2 | darwin | x64
npm ERR! gyp info spawn make
npm ERR! gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
npm ERR! In file included from ../src/backend/Backend.cc:1:
npm ERR! In file included from ../src/backend/Backend.h:6:
npm ERR! In file included from ../../nan/nan.h:60:
npm ERR! In file included from /nix/store/yi7j6spqqz6zigyfrqkd3kwmzx7n75qn-nodejs-20.12.2-source/src/node.h:73:
npm ERR! In file included from /nix/store/yi7j6spqqz6zigyfrqkd3kwmzx7n75qn-nodejs-20.12.2-source/deps/v8/include/v8.h:21:
npm ERR! In file included from /nix/store/8kv4c66q885l6bd3z72s55r2fm7bkzwa-libcxx-16.0.6-dev/include/c++/v1/memory:884:
npm ERR! In file included from /nix/store/8kv4c66q885l6bd3z72s55r2fm7bkzwa-libcxx-16.0.6-dev/include/c++/v1/__memory/allocate_at_least.h:13:
npm ERR! In file included from /nix/store/8kv4c66q885l6bd3z72s55r2fm7bkzwa-libcxx-16.0.6-dev/include/c++/v1/__memory/allocator_traits.h:14:
npm ERR! In file included from /nix/store/8kv4c66q885l6bd3z72s55r2fm7bkzwa-libcxx-16.0.6-dev/include/c++/v1/__memory/construct_at.h:23:
npm ERR! /nix/store/8kv4c66q885l6bd3z72s55r2fm7bkzwa-libcxx-16.0.6-dev/include/c++/v1/new:355:14: error: no member named 'aligned_alloc' in the global namespace
npm ERR!     return ::aligned_alloc(__alignment, __size > __rounded_size ? __size : __rounded_size);
npm ERR!            ~~^
npm ERR! In file included from ../src/backend/Backend.cc:1:
npm ERR! ../src/backend/Backend.h:60:14: warning: private field 'backend' is not used [-Wunused-private-field]
npm ERR!     Backend* backend;
npm ERR!              ^
npm ERR! 1 warning and 1 error generated.
npm ERR! make: *** [canvas.target.mk:155: Release/obj.target/canvas/src/backend/Backend.o] Error 1
npm ERR! gyp ERR! build error 
npm ERR! gyp ERR! stack Error: `make` failed with exit code: 2
npm ERR! gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/wyxhqm3ayhsdfzg87rppmjiy3z7xjy6m-nodejs-20.12.2/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:209:23)
npm ERR! gyp ERR! System Darwin 23.4.0
npm ERR! gyp ERR! command "/nix/store/wyxhqm3ayhsdfzg87rppmjiy3z7xjy6m-nodejs-20.12.2/bin/node" "/nix/store/wyxhqm3ayhsdfzg87rppmjiy3z7xjy6m-nodejs-20.12.2/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "build" "--fallback-to-build" "--update>
npm ERR! gyp ERR! cwd /private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/canvas
npm ERR! gyp ERR! node -v v20.12.2
npm ERR! gyp ERR! node-gyp -v v10.0.1
npm ERR! gyp ERR! not ok 
npm ERR! node-pre-gyp ERR! build error 
npm ERR! node-pre-gyp ERR! stack Error: Failed to execute '/nix/store/wyxhqm3ayhsdfzg87rppmjiy3z7xjy6m-nodejs-20.12.2/bin/node /nix/store/wyxhqm3ayhsdfzg87rppmjiy3z7xjy6m-nodejs-20.12.2/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fa>
npm ERR! node-pre-gyp ERR! stack     at ChildProcess.<anonymous> (/private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm ERR! node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:518:28)
npm ERR! node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1105:16)
npm ERR! node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:305:5)
npm ERR! node-pre-gyp ERR! System Darwin 23.4.0
npm ERR! node-pre-gyp ERR! command "/nix/store/wyxhqm3ayhsdfzg87rppmjiy3z7xjy6m-nodejs-20.12.2/bin/node" "/private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/.bin/node-pre-gyp" "install" "--fallback-to-build" "--update-binary"
npm ERR! node-pre-gyp ERR! cwd /private/tmp/nix-build-jellyfin-web-10.9.0.drv-0/source/node_modules/canvas
npm ERR! node-pre-gyp ERR! node -v v20.12.2
npm ERR! node-pre-gyp ERR! node-pre-gyp -v v1.0.10
npm ERR! node-pre-gyp ERR! not ok
```
