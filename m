From: "thenonameguy" <thenonameguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: support aarch64-darwin platform
Date: Sat, 27 Apr 2024 09:46:59 +0000
Message-ID: <305559.c2080434797@nixpkgs.nixlore.dev>
In-Reply-To: <305559@nixpkgs.nixlore.dev>
References: <305559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305559#issuecomment-2080434797
X-GitHub-Login: thenonameguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofborg can't build this on x86_64-darwin

Thanks, the issue is with compiling https://github.com/ikatyang/tree-sitter-yaml

```
npm ERR! path /private/tmp/nix-build-authentik-website-2024.2.2.drv-0/source/website/node_modules/tree-sitter-yaml
npm ERR! command failed
npm ERR! command sh -c node-gyp rebuild
npm ERR! make: Entering directory '/private/tmp/nix-build-authentik-website-2024.2.2.drv-0/source/website/node_modules/tree-sitter-yaml/build'
npm ERR!   CXX(target) Release/obj.target/tree_sitter_yaml_binding/bindings/node/binding.o
npm ERR! make: Leaving directory '/private/tmp/nix-build-authentik-website-2024.2.2.drv-0/source/website/node_modules/tree-sitter-yaml/build'
npm ERR! gyp info it worked if it ends with ok
npm ERR! gyp info using node-gyp@10.0.1
npm ERR! gyp info using node@20.12.2 | darwin | x64
npm ERR! gyp info find Python using Python version 3.11.9 found at "/nix/store/d0lpzyjad99g4rm84d4mj3mw1iq8hl03-python3-3.11.9/bin/python3"
npm ERR! gyp WARN read config.gypi ENOENT: no such file or directory, open '/nix/store/dmrzg234zmk5k94s7zk6yf7cy3scffgx-nodejs-20.12.2-source/include/node/config.gypi'
npm ERR! gyp info spawn /nix/store/d0lpzyjad99g4rm84d4mj3mw1iq8hl03-python3-3.11.9/bin/python3
npm ERR! gyp info spawn args [
npm ERR! gyp info spawn args '/nix/store/49d07knzwmlaggcq86d98fpzqa70a2ya-nodejs-20.12.2/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py',
npm ERR! gyp info spawn args 'binding.gyp',
npm ERR! gyp info spawn args '-f',
npm ERR! gyp info spawn args 'make',
npm ERR! gyp info spawn args '-I',
npm ERR! gyp info spawn args '/private/tmp/nix-build-authentik-website-2024.2.2.drv-0/source/website/node_modules/tree-sitter-yaml/build/config.gypi',
npm ERR! gyp info spawn args '-I',
npm ERR! gyp info spawn args '/nix/store/49d07knzwmlaggcq86d98fpzqa70a2ya-nodejs-20.12.2/lib/node_modules/npm/node_modules/node-gyp/addon.gypi',
npm ERR! gyp info spawn args '-I',
npm ERR! gyp info spawn args '/nix/store/dmrzg234zmk5k94s7zk6yf7cy3scffgx-nodejs-20.12.2-source/common.gypi',
npm ERR! gyp info spawn args '-Dlibrary=shared_library',
npm ERR! gyp info spawn args '-Dvisibility=default',
npm ERR! gyp info spawn args '-Dnode_root_dir=/nix/store/dmrzg234zmk5k94s7zk6yf7cy3scffgx-nodejs-20.12.2-source',
npm ERR! gyp info spawn args '-Dnode_gyp_dir=/nix/store/49d07knzwmlaggcq86d98fpzqa70a2ya-nodejs-20.12.2/lib/node_modules/npm/node_modules/node-gyp',
npm ERR! gyp info spawn args '-Dnode_lib_file=/nix/store/dmrzg234zmk5k94s7zk6yf7cy3scffgx-nodejs-20.12.2-source/$(Configuration)/node.lib',
npm ERR! gyp info spawn args '-Dmodule_root_dir=/private/tmp/nix-build-authentik-website-2024.2.2.drv-0/source/website/node_modules/tree-sitter-yaml',
npm ERR! gyp info spawn args '-Dnode_engine=v8',
npm ERR! gyp info spawn args '--depth=.',
npm ERR! gyp info spawn args '--no-parallel',
npm ERR! gyp info spawn args '--generator-output',
npm ERR! gyp info spawn args 'build',
npm ERR! gyp info spawn args '-Goutput_dir=.'
npm ERR! gyp info spawn args ]
npm ERR! gyp info spawn make
npm ERR! gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
npm ERR! In file included from ../bindings/node/binding.cc:2:
npm ERR! In file included from /nix/store/dmrzg234zmk5k94s7zk6yf7cy3scffgx-nodejs-20.12.2-source/src/node.h:73:
npm ERR! In file included from /nix/store/dmrzg234zmk5k94s7zk6yf7cy3scffgx-nodejs-20.12.2-source/deps/v8/include/v8.h:21:
npm ERR! In file included from /nix/store/xg2m3mbydbkvbg4zb86zvgg4c35hj1mi-libcxx-16.0.6-dev/include/c++/v1/memory:884:
npm ERR! In file included from /nix/store/xg2m3mbydbkvbg4zb86zvgg4c35hj1mi-libcxx-16.0.6-dev/include/c++/v1/__memory/allocate_at_least.h:13:
npm ERR! In file included from /nix/store/xg2m3mbydbkvbg4zb86zvgg4c35hj1mi-libcxx-16.0.6-dev/include/c++/v1/__memory/allocator_traits.h:14:
npm ERR! In file included from /nix/store/xg2m3mbydbkvbg4zb86zvgg4c35hj1mi-libcxx-16.0.6-dev/include/c++/v1/__memory/construct_at.h:23:
npm ERR! /nix/store/xg2m3mbydbkvbg4zb86zvgg4c35hj1mi-libcxx-16.0.6-dev/include/c++/v1/new:355:14: error: no member named 'aligned_alloc' in the global namespace
npm ERR!     return ::aligned_alloc(__alignment, __size > __rounded_size ? __size : __rounded_size);
npm ERR!            ~~^
npm ERR! 1 error generated.
npm ERR! make: *** [tree_sitter_yaml_binding.target.mk:128: Release/obj.target/tree_sitter_yaml_binding/bindings/node/binding.o] Error 1
```

I've tried fixing it, with not much success.
I'll concede for now, and only enable the build for `aarch64-darwin`, as it's an improvement to compared to the status quo (and useful for me).
