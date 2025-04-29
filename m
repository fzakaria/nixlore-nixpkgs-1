From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.jupyterlab: 4.3.6 -> 4.4.1; python312Packages.notebook: 7.3.3 -> 7.4.1; build from source
Date: Tue, 29 Apr 2025 07:03:36 +0000
Message-ID: <402327.c2837710947@nixpkgs.nixlore.dev>
In-Reply-To: <402327@nixpkgs.nixlore.dev>
References: <402327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402327#issuecomment-2837710947
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was merged while `notebook` fails on `aarch64-linux`:
```
➤ @parcel/watcher@npm:2.0.4 must be built because it never has been before or the last one failed
➤ @fortawesome/fontawesome-free@npm:5.15.4 must be built because it never has been before or the last one failed
➤ core-js@npm:3.37.1 must be built because it never has been before or the last one failed
➤ YN0000: │ core-js@npm:3.37.1 STDOUT Thank you for using core-js ( https://github.com/zloirock/core-js ) for polyfilling JavaScript standard library!
➤ YN0000: │ core-js@npm:3.37.1 STDOUT
➤ YN0000: │ core-js@npm:3.37.1 STDOUT The project needs your help! Please consider supporting core-js:
➤ YN0000: │ core-js@npm:3.37.1 STDOUT > https://opencollective.com/core-js
➤ YN0000: │ core-js@npm:3.37.1 STDOUT > https://patreon.com/zloirock
➤ YN0000: │ core-js@npm:3.37.1 STDOUT > https://boosty.to/zloirock
➤ YN0000: │ core-js@npm:3.37.1 STDOUT > bitcoin: bc1qlea7544qtsmj2rayg0lthvza9fau63ux0fstcz
➤ YN0000: │ core-js@npm:3.37.1 STDOUT
➤ YN0000: │ core-js@npm:3.37.1 STDOUT I highly recommend reading this: https://github.com/zloirock/core-js/blob/master/docs/2023-02-14-so-whats-next.md
➤ YN0000: │ core-js@npm:3.37.1 STDOUT
➤ YN0000: │ @fortawesome/fontawesome-free@npm:5.15.4 STDOUT Font Awesome Free 5.15.4 by @fontawesome - https://fontawesome.com
➤ YN0000: │ @fortawesome/fontawesome-free@npm:5.15.4 STDOUT License - https://fontawesome.com/license/free (Icons: CC BY 4.0, Fonts: SIL OFL 1.1, Code: MIT License)
➤ YN0000: │ @fortawesome/fontawesome-free@npm:5.15.4 STDOUT
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info it worked if it ends with ok
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info using node-gyp@9.4.0
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info using node@22.14.0 | linux | arm64
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR (node:1044) [DEP0060] DeprecationWarning: The `util._extend` API is deprecated. Please use Object.assign() instead.
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR (Use `node --trace-deprecation ...` to show where the warning was created)
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info find Python using Python version 3.12.9 found at "/nix/store/ic0fd07z8wg57idmw7q7iy7dc7md6x72-python3-3.12.9/bin/python3"
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp WARN read config.gypi ENOENT: no such file or directory, open '/nix/store/bdr40fdy165yjzhs0592qskf5cs3hvl4-nodejs-22.14.0-source/include/node/config.gypi'
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn /nix/store/ic0fd07z8wg57idmw7q7iy7dc7md6x72-python3-3.12.9/bin/python3
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args [
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '/build/source/node_modules/node-gyp/gyp/gyp_main.py',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   'binding.gyp',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '-f',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   'make',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '-I',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '/build/source/node_modules/@parcel/watcher/build/config.gypi',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '-I',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '/build/source/node_modules/node-gyp/addon.gypi',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '-I',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '/nix/store/bdr40fdy165yjzhs0592qskf5cs3hvl4-nodejs-22.14.0-source/common.gypi',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '-Dlibrary=shared_library',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '-Dvisibility=default',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '-Dnode_root_dir=/nix/store/bdr40fdy165yjzhs0592qskf5cs3hvl4-nodejs-22.14.0-source',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '-Dnode_gyp_dir=/build/source/node_modules/node-gyp',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '-Dnode_lib_file=/nix/store/bdr40fdy165yjzhs0592qskf5cs3hvl4-nodejs-22.14.0-source/$(Configuration)/node.lib',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '-Dmodule_root_dir=/build/source/node_modules/@parcel/watcher',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '-Dnode_engine=v8',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '--depth=.',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '--no-parallel',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '--generator-output',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   'build',
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args   '-Goutput_dir=.'
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp info spawn args ]
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR Traceback (most recent call last):
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR   File "/build/source/node_modules/node-gyp/gyp/gyp_main.py", line 42, in <module>
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR     import gyp  # noqa: E402
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR     ^^^^^^^^^^
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR   File "/build/source/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 9, in <module>
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR     import gyp.input
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR   File "/build/source/node_modules/node-gyp/gyp/pylib/gyp/input.py", line 19, in <module>
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR     from distutils.version import StrictVersion
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR ModuleNotFoundError: No module named 'distutils'
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp ERR! configure error
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp ERR! stack Error: `gyp` failed with exit code: 1
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp ERR! stack     at ChildProcess.onCpExit (/build/source/node_modules/node-gyp/lib/configure.js:325:16)
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp ERR! stack     at ChildProcess.emit (node:events:518:28)
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:293:12)
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp ERR! System Linux 6.12.25
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp ERR! command "/nix/store/hcblf8qj655kfvnfr5l6py7559w0mp78-nodejs-22.14.0/bin/node" "/build/source/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp ERR! cwd /build/source/node_modules/@parcel/watcher
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp ERR! node -v v22.14.0
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp ERR! node-gyp -v v9.4.0
➤ YN0000: │ @parcel/watcher@npm:2.0.4 STDERR gyp ERR! not ok
➤ @parcel/watcher@npm:2.0.4 couldn't be built successfully (exit code 1, logs can be found here: /build/xfs-c623c988/build.log)
➤ nx@npm:16.10.0 [cc223] must be built because it never has been before or the last one failed
➤ YN0000: └ Completed in 2s 41ms
➤ YN0000: Failed with errors in 3s 759ms
```
