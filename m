From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Thu, 05 Jun 2025 20:25:50 +0000
Message-ID: <262427.rc2130228785@nixpkgs.nixlore.dev>
In-Reply-To: <262427.rc2130047977@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.rc2130047977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2130228785
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebridge-config-ui-x/package.nix b/pkgs/by-name/ho/homebridge-config-ui-x/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      # Required to prevent "ng build" from failing due to
> +      # prompting user for autocompletion
> +      export CI=true
> +    '';
> +
> +  # On darwin, the build failed because openpty() is not declared
> +  # Uses the prebuild version of @homebridge/node-pty-prebuilt-multiarch instead
> +  makeCacheWritable = pkgs.stdenv.hostPlatform.isDarwin;

@JohnRTitor If I don't set this on darwin, the build runs into build issues with `node-pty-prebuilt-multiarch`
```
error: builder for '/nix/store/3hy3hi7ak4hl3ajkylm58psmp4wv0292-homebridge-config-ui-x-4.75.0.drv' failed with exit code 1;
       last 25 log lines:
       > npm error In file included from /nix/store/q53z5fvh5gl581fw123nn8b5ghbllvz1-nodejs-22.14.0-source/deps/v8/include/v8-object.h:10:
       > npm error /nix/store/q53z5fvh5gl581fw123nn8b5ghbllvz1-nodejs-22.14.0-source/deps/v8/include/v8-persistent-handle.h:512:26: warning: cast from 'typename WeakCallbackInfo<ObjectWrap>::Callback' (aka 'void (*)(const WeakCallbackInfo<ObjectWrap> &)') to 'Callback' (aka 'void (*)(const WeakCallbackInfo<void> &)') converts to incompatible function type [-Wcast-function-type-mismatch]
       > npm error   512 |                          reinterpret_cast<Callback>(callback), type);
       > npm error       |                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > npm error ../../../nan/nan_object_wrap.h:64:50: note: in instantiation of function template specialization 'v8::PersistentBase<v8::Object>::SetWeak<Nan::ObjectWrap>' requested here
       > npm error    64 |     persistent().v8::PersistentBase<v8::Object>::SetWeak(
       > npm error       |                                                  ^
       > npm error 5 warnings and 1 error generated.
       > npm error make: *** [pty.target.mk:124: Release/obj.target/pty/src/unix/pty.o] Error 1
       > npm error gyp ERR! build error
       > npm error gyp ERR! stack Error: `make` failed with exit code: 2
       > npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/g5bv4gi6p7ryhs2hbaryxs6ivsxa6lqc-nodejs-22.14.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:216:23)
       > npm error gyp ERR! System Darwin 24.5.0
       > npm error gyp ERR! command "/nix/store/g5bv4gi6p7ryhs2hbaryxs6ivsxa6lqc-nodejs-22.14.0/bin/node" "/nix/store/g5bv4gi6p7ryhs2hbaryxs6ivsxa6lqc-nodejs-22.14.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
       > npm error gyp ERR! cwd /private/tmp/nix-build-homebridge-config-ui-x-4.75.0.drv-0/source/node_modules/@homebridge/node-pty-prebuilt-multiarch
       > npm error gyp ERR! node -v v22.14.0
       > npm error gyp ERR! node-gyp -v v11.0.0
       > npm error gyp ERR! not ok
       > npm notice
       > npm notice New major version of npm available! 10.9.2 -> 11.4.1
       > npm notice Changelog: https://github.com/npm/cli/releases/tag/v11.4.1
       > npm notice To update run: npm install -g npm@11.4.1
       > npm notice
       > npm error Log files were not written due to an error writing to the directory: /nix/store/vcggs0919rcmslxk8xskd7r2v69qv4xj-homebridge-config-ui-x-4.75.0-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```
Note also the `makeCacheWriteable=` part of the `preBuild` as the `ui` subdirectory also fails on darwin without it.

I saw this pattern in other packages, like here: https://github.com/NixOS/nixpkgs/blob/12943bb18fb1bb7fe6de2dd9fad4557196cff200/pkgs/by-name/in/inshellisense/package.nix

But, maybe there's a different solution?
