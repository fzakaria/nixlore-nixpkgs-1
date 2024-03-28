From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: 1.85.1 -> 1.87.1
Date: Thu, 28 Mar 2024 17:07:36 +0000
Message-ID: <298305.c2025711213@nixpkgs.nixlore.dev>
In-Reply-To: <298305@nixpkgs.nixlore.dev>
References: <298305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298305#issuecomment-2025711213
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not compiling, @ck3d a:

nix run nixpkgs#openvscode-server

returns the error:
```
rucadi@Rucadi:~$ nix run nixpkgs#openvscode-server
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled
error: builder for '/nix/store/sza40yyfjsvr0gnjdp92alrm11sqwmxx-openvscode-server-1.87.1.drv' failed with exit code 1;
       last 25 log lines:
       > npm ERR! ../node_modules/node-addon-api/napi-inl.h:3805:41:   required from 'static void Napi::InstanceWrap<T>::AttachPropData(napi_env, napi_value, const napi_property_descriptor*) [with T = node_kerberos::KerberosServer; napi_env = napi_env__*; napi_value = napi_value__*]'
       > npm ERR! ../node_modules/node-addon-api/napi-inl.h:4211:24:   required from 'static Napi::Function Napi::ObjectWrap<T>::DefineClass(Napi::Env, const char*, size_t, const napi_property_descriptor*, void*) [with T = node_kerberos::KerberosServer; size_t = long unsigned int]'
       > npm ERR! ../node_modules/node-addon-api/napi-inl.h:4224:21:   required from 'static Napi::Function Napi::ObjectWrap<T>::DefineClass(Napi::Env, const char*, const std::initializer_list<Napi::ClassPropertyDescriptor<T> >&, void*) [with T = node_kerberos::KerberosServer]'
       > npm ERR! ../src/kerberos.cc:95:20:   required from here
       > npm ERR! ../node_modules/node-addon-api/napi-inl.h:64:47: error: invalid conversion from 'napi_finalize' {aka 'void (*)(napi_env__*, void*, void*)'} to 'node_api_nogc_finalize' {aka 'void (*)(const napi_env__*, void*, void*)'} [-fpermissive]
       > npm ERR!    64 |   status = napi_add_finalizer(env, obj, data, finalizer, hint, nullptr);
       > npm ERR!       |                                               ^~~~~~~~~
       > npm ERR!       |                                               |
       > npm ERR!       |                                               napi_finalize {aka void (*)(napi_env__*, void*, void*)}
       > npm ERR! /nix/store/z5kba7kzgam364xkaxqzdhxjadh2mbqp-nodejs-18.20.0/include/node/js_native_api.h:516:43: note:   initializing argument 4 of 'napi_status napi_add_finalizer(napi_env, napi_value, void*, node_api_nogc_finalize, void*, napi_ref__**)'
       > npm ERR!   516 |                    node_api_nogc_finalize finalize_cb,
       > npm ERR!       |                    ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~
       > npm ERR! make: *** [kerberos.target.mk:110: Release/obj.target/kerberos/src/kerberos.o] Error 1
       > npm ERR! gyp ERR! build error
       > npm ERR! gyp ERR! stack Error: `make` failed with exit code: 2
       > npm ERR! gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/z5kba7kzgam364xkaxqzdhxjadh2mbqp-nodejs-18.20.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:209:23)
       > npm ERR! gyp ERR! System Linux 5.15.146.1-microsoft-standard-WSL2
       > npm ERR! gyp ERR! command "/nix/store/z5kba7kzgam364xkaxqzdhxjadh2mbqp-nodejs-18.20.0/bin/node" "/nix/store/z5kba7kzgam364xkaxqzdhxjadh2mbqp-nodejs-18.20.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
       > npm ERR! gyp ERR! cwd /build/source/remote/node_modules/kerberos
       > npm ERR! gyp ERR! node -v v18.20.0
       > npm ERR! gyp ERR! node-gyp -v v10.0.1
       > npm ERR! gyp ERR! not ok
       >
       > npm ERR! A complete log of this run can be found in: /build/source/.npm/_logs/2024-03-28T17_06_36_821Z-debug-0.log
       >
       For full logs, run 'nix-store -l /nix/store/sza40yyfjsvr0gnjdp92alrm11sqwmxx-openvscode-server-1.87.1.drv'.
```
