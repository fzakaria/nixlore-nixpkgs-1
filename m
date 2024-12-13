From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cross-seed: init at 6.8.4
Date: Fri, 13 Dec 2024 07:55:10 +0000
Message-ID: <329243.c2540809939@nixpkgs.nixlore.dev>
In-Reply-To: <329243@nixpkgs.nixlore.dev>
References: <329243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329243#issuecomment-2540809939
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with Node 22 (next default version)
```
npm error code 1
npm error path /build/source/node_modules/better-sqlite3
npm error command failed
npm error command sh -c prebuild-install || node-gyp rebuild --release
npm error make: Entering directory '/build/source/node_modules/better-sqlite3/build'
npm error   TOUCH ba23eeee118cd63e16015df367567cb043fed872.intermediate
npm error   ACTION deps_sqlite3_gyp_locate_sqlite3_target_copy_builtin_sqlite3 ba23eeee118cd63e16015df367567cb043fed872.intermediate
npm error   TOUCH Release/obj.target/deps/locate_sqlite3.stamp
npm error   CC(target) Release/obj.target/sqlite3/gen/sqlite3/sqlite3.o
npm error rm -f Release/obj.target/deps/sqlite3.a Release/obj.target/deps/sqlite3.a.ar-file-list; mkdir -p `dirname Release/obj.target/deps/sqlite3.a`
npm error ar crs Release/obj.target/deps/sqlite3.a @Release/obj.target/deps/sqlite3.a.ar-file-list
npm error   COPY Release/sqlite3.a
npm error   CXX(target) Release/obj.target/better_sqlite3/src/better_sqlite3.o
npm error rm ba23eeee118cd63e16015df367567cb043fed872.intermediate
npm error make: Leaving directory '/build/source/node_modules/better-sqlite3/build'
npm error prebuild-install warn install EACCES: permission denied, access '/nix/store/zlf6szbmqhqjif8l7nw9j4p1mqnng414-cross-seed-6.0.0-43-npm-deps'
npm error gyp info it worked if it ends with ok
npm error gyp info using node-gyp@10.2.0
npm error gyp info using node@22.11.0 | linux | x64
npm error gyp info find Python using Python version 3.12.8 found at "/nix/store/x4lg63xzq1k5p03s7a9bznxdja48y075-python3-3.12.8/bin/python3"
npm error gyp WARN read config.gypi ENOENT: no such file or directory, open '/nix/store/ijj0ddv1mygxmvsn6pyn3z5ihgigx713-nodejs-22.11.0-source/include/node/config.gypi'
npm error gyp info spawn /nix/store/x4lg63xzq1k5p03s7a9bznxdja48y075-python3-3.12.8/bin/python3
npm error gyp info spawn args [
npm error gyp info spawn args '/nix/store/adl6i2y4r6nd6vgx9bm71z4gqcv53qg5-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py',
npm error gyp info spawn args 'binding.gyp',
npm error gyp info spawn args '-f',
npm error gyp info spawn args 'make',
npm error gyp info spawn args '-I',
npm error gyp info spawn args '/build/source/node_modules/better-sqlite3/build/config.gypi',
npm error gyp info spawn args '-I',
npm error gyp info spawn args '/nix/store/adl6i2y4r6nd6vgx9bm71z4gqcv53qg5-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp/addon.gypi',
npm error gyp info spawn args '-I',
npm error gyp info spawn args '/nix/store/ijj0ddv1mygxmvsn6pyn3z5ihgigx713-nodejs-22.11.0-source/common.gypi',
npm error gyp info spawn args '-Dlibrary=shared_library',
npm error gyp info spawn args '-Dvisibility=default',
npm error gyp info spawn args '-Dnode_root_dir=/nix/store/ijj0ddv1mygxmvsn6pyn3z5ihgigx713-nodejs-22.11.0-source',
npm error gyp info spawn args '-Dnode_gyp_dir=/nix/store/adl6i2y4r6nd6vgx9bm71z4gqcv53qg5-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp',
npm error gyp info spawn args '-Dnode_lib_file=/nix/store/ijj0ddv1mygxmvsn6pyn3z5ihgigx713-nodejs-22.11.0-source/$(Configuration)/node.lib',
npm error gyp info spawn args '-Dmodule_root_dir=/build/source/node_modules/better-sqlite3',
npm error gyp info spawn args '-Dnode_engine=v8',
npm error gyp info spawn args '--depth=.',
npm error gyp info spawn args '--no-parallel',
npm error gyp info spawn args '--generator-output',
npm error gyp info spawn args 'build',
npm error gyp info spawn args '-Goutput_dir=.'
npm error gyp info spawn args ]
npm error gyp info spawn make
npm error gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
npm error In file included from ./src/better_sqlite3.lzz:11,
npm error                  from ../src/better_sqlite3.cpp:4:
npm error /nix/store/ijj0ddv1mygxmvsn6pyn3z5ihgigx713-nodejs-22.11.0-source/src/node.h:1252:7: warning: cast between incompatible function types from 'void (*)(v8::Local<v8::Object>, v8::Local<v8::Value>, v8::Local<v8::Context>)' to 'node::addon_context_register_func' {aka 'void (*)(v8::Local<v8::Object>, v8::Local<v8::Value>, v8::Local<v8::Context>, void*)'} [-Wcast-function-type]
npm error  1252 |       (node::addon_context_register_func) (regfunc),                  \
npm error       |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error /nix/store/ijj0ddv1mygxmvsn6pyn3z5ihgigx713-nodejs-22.11.0-source/src/node.h:1270:3: note: in expansion of macro 'NODE_MODULE_CONTEXT_AWARE_X'
npm error  1270 |   NODE_MODULE_CONTEXT_AWARE_X(modname, regfunc, NULL, 0)
npm error       |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~
npm error /nix/store/ijj0ddv1mygxmvsn6pyn3z5ihgigx713-nodejs-22.11.0-source/src/node.h:1301:3: note: in expansion of macro 'NODE_MODULE_CONTEXT_AWARE'
npm error  1301 |   NODE_MODULE_CONTEXT_AWARE(NODE_GYP_MODULE_NAME,                     \
npm error       |   ^~~~~~~~~~~~~~~~~~~~~~~~~
npm error ./src/better_sqlite3.lzz:67:1: note: in expansion of macro 'NODE_MODULE_INIT'
npm error ./src/util/macros.lzz: In function 'void SetPrototypeGetter(v8::Isolate*, v8::Local<v8::External>, v8::Local<v8::FunctionTemplate>, const char*, v8::AccessorGetterCallback)':
npm error ./src/util/macros.lzz:150:46: error: no matching function for call to 'v8::ObjectTemplate::SetAccessor(v8::Local<v8::String>, void (*&)(v8::Local<v8::String>, const v8::PropertyCallbackInfo<v8::Value>&), int, v8::Local<v8::External>&, v8::AccessControl, v8::PropertyAttribute)'
npm error In file included from /nix/store/ijj0ddv1mygxmvsn6pyn3z5ihgigx713-nodejs-22.11.0-source/deps/v8/include/v8-function.h:15,
npm error                  from /nix/store/ijj0ddv1mygxmvsn6pyn3z5ihgigx713-nodejs-22.11.0-source/deps/v8/include/v8.h:33,
npm error                  from /nix/store/ijj0ddv1mygxmvsn6pyn3z5ihgigx713-nodejs-22.11.0-source/src/node.h:73:
npm error /nix/store/ijj0ddv1mygxmvsn6pyn3z5ihgigx713-nodejs-22.11.0-source/deps/v8/include/v8-template.h:1055:8: note: candidate: 'void v8::ObjectTemplate::SetAccessor(v8::Local<v8::Name>, v8::AccessorNameGetterCallback, v8::AccessorNameSetterCallback, v8::Local<v8::Value>, v8::PropertyAttribute, v8::SideEffectType, v8::SideEffectType)'
npm error  1055 |   void SetAccessor(
npm error       |        ^~~~~~~~~~~
npm error /nix/store/ijj0ddv1mygxmvsn6pyn3z5ihgigx713-nodejs-22.11.0-source/deps/v8/include/v8-template.h:1058:61: note:   no known conversion for argument 5 from 'v8::AccessControl' to 'v8::PropertyAttribute'
npm error  1058 |       Local<Value> data = Local<Value>(), PropertyAttribute attribute = None,
npm error       |                                           ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~
npm error /nix/store/ijj0ddv1mygxmvsn6pyn3z5ihgigx713-nodejs-22.11.0-source/deps/v8/include/v8-template.h:1049:8: note: candidate: 'void v8::ObjectTemplate::SetAccessor(v8::Local<v8::String>, v8::AccessorGetterCallback, v8::AccessorSetterCallback, v8::Local<v8::Value>, v8::PropertyAttribute, v8::SideEffectType, v8::SideEffectType)'
npm error  1049 |   void SetAccessor(
npm error       |        ^~~~~~~~~~~
npm error /nix/store/ijj0ddv1mygxmvsn6pyn3z5ihgigx713-nodejs-22.11.0-source/deps/v8/include/v8-template.h:1052:61: note:   no known conversion for argument 5 from 'v8::AccessControl' to 'v8::PropertyAttribute'
npm error  1052 |       Local<Value> data = Local<Value>(), PropertyAttribute attribute = None,
npm error       |                                           ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~
npm error ./src/util/custom-table.lzz: At global scope:
npm error ./src/util/custom-table.lzz:45:9: warning: missing initializer for member 'sqlite3_module::xIntegrity' [-Wmissing-field-initializers]
npm error ./src/util/custom-table.lzz:72:9: warning: missing initializer for member 'sqlite3_module::xIntegrity' [-Wmissing-field-initializers]
npm error ./src/util/data.lzz: In function 'v8::Local<v8::Value> Data::GetValueJS(v8::Isolate*, sqlite3_stmt*, int, bool)':
npm error ./src/util/data.lzz:73:92: warning: this statement may fall through [-Wimplicit-fallthrough=]
npm error ./src/util/data.lzz:73:197: note: here
npm error ./src/util/data.lzz: In function 'v8::Local<v8::Value> Data::GetValueJS(v8::Isolate*, sqlite3_value*, bool)':
npm error ./src/util/data.lzz:77:81: warning: this statement may fall through [-Wimplicit-fallthrough=]
npm error ./src/util/data.lzz:77:175: note: here
npm error make: *** [better_sqlite3.target.mk:118: Release/obj.target/better_sqlite3/src/better_sqlite3.o] Error 1
npm error gyp ERR! build error 
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/adl6i2y4r6nd6vgx9bm71z4gqcv53qg5-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:216:23)
npm error gyp ERR! System Linux 6.6.63
npm error gyp ERR! command "/nix/store/adl6i2y4r6nd6vgx9bm71z4gqcv53qg5-nodejs-22.11.0/bin/node" "/nix/store/adl6i2y4r6nd6vgx9bm71z4gqcv53qg5-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild" "--release"
npm error gyp ERR! cwd /build/source/node_modules/better-sqlite3
npm error gyp ERR! node -v v22.11.0
npm error gyp ERR! node-gyp -v v10.2.0
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/zlf6szbmqhqjif8l7nw9j4p1mqnng414-cross-seed-6.0.0-43-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```
