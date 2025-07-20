From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sun, 20 Jul 2025 16:33:00 +0000
Message-ID: <262427.c3094636154@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#issuecomment-3094636154
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
1 johnrtitor@darwin01 ~ % nix build --print-out-paths "github:nixos/nixpkgs/refs/pull/262427/merge#homebridge-config-ui-x"
error: builder for '/nix/store/6h7dwfkxvqb22l951na7mzkhmwixw19p-homebridge-config-ui-x-4.78.1.drv' failed with exit code 1;
       last 25 log lines:
       > npm error       |                  ^
       > npm error In file included from ../src/unix/pty.cc:20:
       > npm error In file included from ../../../nan/nan.h:62:
       > npm error In file included from /nix/store/b9dlk23pg0m4i5q15izcqafbmi8gbmbx-nodejs-22.17.0-source/src/node.h:74:
       > npm error In file included from /nix/store/b9dlk23pg0m4i5q15izcqafbmi8gbmbx-nodejs-22.17.0-source/deps/v8/include/v8.h:24:
       > npm error In file included from /nix/store/b9dlk23pg0m4i5q15izcqafbmi8gbmbx-nodejs-22.17.0-source/deps/v8/include/v8-array-buffer.h:13:
       > npm error In file included from /nix/store/b9dlk23pg0m4i5q15izcqafbmi8gbmbx-nodejs-22.17.0-source/deps/v8/include/v8-object.h:10:
       > npm error /nix/store/b9dlk23pg0m4i5q15izcqafbmi8gbmbx-nodejs-22.17.0-source/deps/v8/include/v8-persistent-handle.h:512:26: warning: cast from 'typename WeakCallbackInfo<ObjectWrap>::Callback' (aka 'void (*)(const WeakCallbackInfo<ObjectWrap> &)') to 'Callback' (aka 'void (*)(const WeakCallbackInfo<void> &)') converts to incompatible function type [-Wcast-function-type-mismatch]
       > npm error   512 |                          reinterpret_cast<Callback>(callback), type);
       > npm error       |                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > npm error ../../../nan/nan_object_wrap.h:64:50: note: in instantiation of function template specialization 'v8::PersistentBase<v8::Object>::SetWeak<Nan::ObjectWrap>' requested here
       > npm error    64 |     persistent().v8::PersistentBase<v8::Object>::SetWeak(
       > npm error       |                                                  ^
       > npm error 5 warnings and 1 error generated.
       > npm error make: *** [pty.target.mk:124: Release/obj.target/pty/src/unix/pty.o] Error 1
       > npm error gyp ERR! build error
       > npm error gyp ERR! stack Error: `make` failed with exit code: 2
       > npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/gaq6v57mm40g1974hyg1vvxgzxqh16af-nodejs-22.17.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:216:23)
       > npm error gyp ERR! System Darwin 24.5.0
       > npm error gyp ERR! command "/nix/store/gaq6v57mm40g1974hyg1vvxgzxqh16af-nodejs-22.17.0/bin/node" "/nix/store/gaq6v57mm40g1974hyg1vvxgzxqh16af-nodejs-22.17.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
       > npm error gyp ERR! cwd /private/tmp/nix-build-homebridge-config-ui-x-4.78.1.drv-0/source/node_modules/@homebridge/node-pty-prebuilt-multiarch
       > npm error gyp ERR! node -v v22.17.0
       > npm error gyp ERR! node-gyp -v v11.0.0
       > npm error gyp ERR! not ok
       > npm error A complete log of this run can be found in: /private/tmp/nix-build-homebridge-config-ui-x-4.78.1.drv-0/cache/_logs/2025-07-20T16_31_21_344Z-debug-0.log
       For full logs, run:
         nix log /nix/store/6h7dwfkxvqb22l951na7mzkhmwixw19p-homebridge-config-ui-x-4.78.1.drv
nix build --print-out-paths   5.96s user 7.73s system 21% cpu 1:04.52 total
```
Tried on nix-community darwin builder.

If darwin support can't be fixed, we can mark it broken on darwin, then merge this.
