From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need help resolving node-gyp issue for new package (scrypted)
Date: Mon, 17 Feb 2025 16:35:57 +0000
Message-ID: <372605.c2663607179@nixpkgs.nixlore.dev>
In-Reply-To: <372605@nixpkgs.nixlore.dev>
References: <372605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372605#issuecomment-2663607179
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scrypted package, where I encountered this node-gyp issue, is using a custom hook. I applied the [change by removing srcOnly](https://github.com/omares/nix-homelab/blob/main/modules/packages/hooks.nix#L15), [re-enabled the `npm rebuild` command](https://github.com/omares/nix-homelab/blob/main/modules/packages/npm-config-hook.sh#L105-L112), and ran the build command `nix build .#scrypted -L --verbose --show-trace`. See this branch https://github.com/omares/nix-homelab/compare/test_node_gyp_fix?expand=1

Here is the full error log output of the first run before applying `makeCacheWritable`.
```
scrypted> npm error code 1
scrypted> npm error path /private/tmp/nix-build-scrypted-0.137.0.drv-0/source/server/node_modules/@scrypted/node-pty
scrypted> npm error command failed
scrypted> npm error command sh -c prebuild-install || node-gyp rebuild
scrypted> npm error prebuild-install warn install EACCES: permission denied, access '/nix/store/36zfqv3bwq4k4jvslzxmmp4ip7iaikin-scrypted-0.137.0-npm-deps'
scrypted> npm error gyp info it worked if it ends with ok
scrypted> npm error gyp info using node-gyp@10.1.0
scrypted> npm error gyp info using node@20.18.1 | darwin | arm64
scrypted> npm error gyp info find Python using Python version 3.12.8 found at "/nix/store/8zc3wcplydp8gsxms24scpzdca438dk5-python3-3.12.8/bin/python3"
scrypted> npm error gyp info spawn /nix/store/8zc3wcplydp8gsxms24scpzdca438dk5-python3-3.12.8/bin/python3
scrypted> npm error gyp info spawn args [
scrypted> npm error gyp info spawn args '/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py',
scrypted> npm error gyp info spawn args 'binding.gyp',
scrypted> npm error gyp info spawn args '-f',
scrypted> npm error gyp info spawn args 'make',
scrypted> npm error gyp info spawn args '-I',
scrypted> npm error gyp info spawn args '/private/tmp/nix-build-scrypted-0.137.0.drv-0/source/server/node_modules/@scrypted/node-pty/build/config.gypi',
scrypted> npm error gyp info spawn args '-I',
scrypted> npm error gyp info spawn args '/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp/addon.gypi',
scrypted> npm error gyp info spawn args '-I',
scrypted> npm error gyp info spawn args '/nix/store/9vkabbbbyfn8hv5l1r8fm59d27imq460-nodejs-22.11.0/include/node/common.gypi',
scrypted> npm error gyp info spawn args '-Dlibrary=shared_library',
scrypted> npm error gyp info spawn args '-Dvisibility=default',
scrypted> npm error gyp info spawn args '-Dnode_root_dir=/nix/store/9vkabbbbyfn8hv5l1r8fm59d27imq460-nodejs-22.11.0',
scrypted> npm error gyp info spawn args '-Dnode_gyp_dir=/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp',
scrypted> npm error gyp info spawn args '-Dnode_lib_file=/nix/store/9vkabbbbyfn8hv5l1r8fm59d27imq460-nodejs-22.11.0/$(Configuration)/node.lib',
scrypted> npm error gyp info spawn args '-Dmodule_root_dir=/private/tmp/nix-build-scrypted-0.137.0.drv-0/source/server/node_modules/@scrypted/node-pty',
scrypted> npm error gyp info spawn args '-Dnode_engine=v8',
scrypted> npm error gyp info spawn args '--depth=.',
scrypted> npm error gyp info spawn args '--no-parallel',
scrypted> npm error gyp info spawn args '--generator-output',
scrypted> npm error gyp info spawn args 'build',
scrypted> npm error gyp info spawn args '-Goutput_dir=.'
scrypted> npm error gyp info spawn args ]
scrypted> npm error node:internal/modules/cjs/loader:1228
scrypted> npm error   throw err;
scrypted> npm error   ^
scrypted> npm error
scrypted> npm error Error: Cannot find module 'node-addon-api'
scrypted> npm error Require stack:
scrypted> npm error - /private/tmp/nix-build-scrypted-0.137.0.drv-0/source/server/node_modules/@scrypted/node-pty/[eval]
scrypted> npm error     at Module._resolveFilename (node:internal/modules/cjs/loader:1225:15)
scrypted> npm error     at Module._load (node:internal/modules/cjs/loader:1051:27)
scrypted> npm error     at Module.require (node:internal/modules/cjs/loader:1311:19)
scrypted> npm error     at require (node:internal/modules/helpers:179:18)
scrypted> npm error     at [eval]:1:1
scrypted> npm error     at runScriptInThisContext (node:internal/vm:209:10)
scrypted> npm error     at node:internal/process/execution:118:14
scrypted> npm error     at [eval]-wrapper:6:24
scrypted> npm error     at runScript (node:internal/process/execution:101:62)
scrypted> npm error     at evalScript (node:internal/process/execution:133:3) {
scrypted> npm error   code: 'MODULE_NOT_FOUND',
scrypted> npm error   requireStack: [
scrypted> npm error     '/private/tmp/nix-build-scrypted-0.137.0.drv-0/source/server/node_modules/@scrypted/node-pty/[eval]'
scrypted> npm error   ]
scrypted> npm error }
scrypted> npm error
scrypted> npm error Node.js v20.18.1
scrypted> npm error gyp: Call to 'node -p "require('node-addon-api').targets"' returned exit status 1 while in binding.gyp. while trying to load binding.gyp
scrypted> npm error gyp ERR! configure error
scrypted> npm error gyp ERR! stack Error: `gyp` failed with exit code: 1
scrypted> npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp/lib/configure.js:297:18)
scrypted> npm error gyp ERR! stack at ChildProcess.emit (node:events:518:28)
scrypted> npm error gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:293:12)
scrypted> npm error gyp ERR! System Darwin 24.3.0
scrypted> npm error gyp ERR! command "/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/bin/node" "/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
scrypted> npm error gyp ERR! cwd /private/tmp/nix-build-scrypted-0.137.0.drv-0/source/server/node_modules/@scrypted/node-pty
scrypted> npm error gyp ERR! node -v v20.18.1
scrypted> npm error gyp ERR! node-gyp -v v10.1.0
scrypted> npm error gyp ERR! not ok
scrypted> npm error Log files were not written due to an error writing to the directory: /nix/store/36zfqv3bwq4k4jvslzxmmp4ip7iaikin-scrypted-0.137.0-npm-deps/_logs
scrypted> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
error: builder for '/nix/store/rzb71scwr596d005lhy49mgvcazvvqk6-scrypted-0.137.0.drv' failed with exit code 1;
       last 25 log lines:
       > npm error     at node:internal/process/execution:118:14
       > npm error     at [eval]-wrapper:6:24
       > npm error     at runScript (node:internal/process/execution:101:62)
       > npm error     at evalScript (node:internal/process/execution:133:3) {
       > npm error   code: 'MODULE_NOT_FOUND',
       > npm error   requireStack: [
       > npm error     '/private/tmp/nix-build-scrypted-0.137.0.drv-0/source/server/node_modules/@scrypted/node-pty/[eval]'
       > npm error   ]
       > npm error }
       > npm error
       > npm error Node.js v20.18.1
       > npm error gyp: Call to 'node -p "require('node-addon-api').targets"' returned exit status 1 while in binding.gyp. while trying to load binding.gyp
       > npm error gyp ERR! configure error
       > npm error gyp ERR! stack Error: `gyp` failed with exit code: 1
       > npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp/lib/configure.js:297:18)
       > npm error gyp ERR! stack at ChildProcess.emit (node:events:518:28)
       > npm error gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:293:12)
       > npm error gyp ERR! System Darwin 24.3.0
       > npm error gyp ERR! command "/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/bin/node" "/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
       > npm error gyp ERR! cwd /private/tmp/nix-build-scrypted-0.137.0.drv-0/source/server/node_modules/@scrypted/node-pty
       > npm error gyp ERR! node -v v20.18.1
       > npm error gyp ERR! node-gyp -v v10.1.0
       > npm error gyp ERR! not ok
       > npm error Log files were not written due to an error writing to the directory: /nix/store/36zfqv3bwq4k4jvslzxmmp4ip7iaikin-scrypted-0.137.0-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       For full logs, run 'nix log /nix/store/rzb71scwr596d005lhy49mgvcazvvqk6-scrypted-0.137.0.drv'.
```
`EACCES: permission denied` indicates that it is attempting to write to the cache directory. To resolve this, I added `makeCacheWritable`, but this resulted in the following error:
```
scrypted> npm error code 1
scrypted> npm error path /private/tmp/nix-build-scrypted-0.137.0.drv-0/source/server/node_modules/@scrypted/node-pty
scrypted> npm error command failed
scrypted> npm error command sh -c prebuild-install || node-gyp rebuild
scrypted> npm error prebuild-install warn install unable to get local issuer certificate
scrypted> npm error gyp info it worked if it ends with ok
scrypted> npm error gyp info using node-gyp@10.1.0
scrypted> npm error gyp info using node@20.18.1 | darwin | arm64
scrypted> npm error gyp info find Python using Python version 3.12.8 found at "/nix/store/8zc3wcplydp8gsxms24scpzdca438dk5-python3-3.12.8/bin/python3"
scrypted> npm error gyp info spawn /nix/store/8zc3wcplydp8gsxms24scpzdca438dk5-python3-3.12.8/bin/python3
scrypted> npm error gyp info spawn args [
scrypted> npm error gyp info spawn args '/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py',
scrypted> npm error gyp info spawn args 'binding.gyp',
scrypted> npm error gyp info spawn args '-f',
scrypted> npm error gyp info spawn args 'make',
scrypted> npm error gyp info spawn args '-I',
scrypted> npm error gyp info spawn args '/private/tmp/nix-build-scrypted-0.137.0.drv-0/source/server/node_modules/@scrypted/node-pty/build/config.gypi',
scrypted> npm error gyp info spawn args '-I',
scrypted> npm error gyp info spawn args '/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp/addon.gypi',
scrypted> npm error gyp info spawn args '-I',
scrypted> npm error gyp info spawn args '/nix/store/9vkabbbbyfn8hv5l1r8fm59d27imq460-nodejs-22.11.0/include/node/common.gypi',
scrypted> npm error gyp info spawn args '-Dlibrary=shared_library',
scrypted> npm error gyp info spawn args '-Dvisibility=default',
scrypted> npm error gyp info spawn args '-Dnode_root_dir=/nix/store/9vkabbbbyfn8hv5l1r8fm59d27imq460-nodejs-22.11.0',
scrypted> npm error gyp info spawn args '-Dnode_gyp_dir=/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp',
scrypted> npm error gyp info spawn args '-Dnode_lib_file=/nix/store/9vkabbbbyfn8hv5l1r8fm59d27imq460-nodejs-22.11.0/$(Configuration)/node.lib',
scrypted> npm error gyp info spawn args '-Dmodule_root_dir=/private/tmp/nix-build-scrypted-0.137.0.drv-0/source/server/node_modules/@scrypted/node-pty',
scrypted> npm error gyp info spawn args '-Dnode_engine=v8',
scrypted> npm error gyp info spawn args '--depth=.',
scrypted> npm error gyp info spawn args '--no-parallel',
scrypted> npm error gyp info spawn args '--generator-output',
scrypted> npm error gyp info spawn args 'build',
scrypted> npm error gyp info spawn args '-Goutput_dir=.'
scrypted> npm error gyp info spawn args ]
scrypted> npm error node:internal/modules/cjs/loader:1228
scrypted> npm error   throw err;
scrypted> npm error   ^
scrypted> npm error
scrypted> npm error Error: Cannot find module 'node-addon-api'
scrypted> npm error Require stack:
scrypted> npm error - /private/tmp/nix-build-scrypted-0.137.0.drv-0/source/server/node_modules/@scrypted/node-pty/[eval]
scrypted> npm error     at Module._resolveFilename (node:internal/modules/cjs/loader:1225:15)
scrypted> npm error     at Module._load (node:internal/modules/cjs/loader:1051:27)
scrypted> npm error     at Module.require (node:internal/modules/cjs/loader:1311:19)
scrypted> npm error     at require (node:internal/modules/helpers:179:18)
scrypted> npm error     at [eval]:1:1
scrypted> npm error     at runScriptInThisContext (node:internal/vm:209:10)
scrypted> npm error     at node:internal/process/execution:118:14
scrypted> npm error     at [eval]-wrapper:6:24
scrypted> npm error     at runScript (node:internal/process/execution:101:62)
scrypted> npm error     at evalScript (node:internal/process/execution:133:3) {
scrypted> npm error   code: 'MODULE_NOT_FOUND',
scrypted> npm error   requireStack: [
scrypted> npm error     '/private/tmp/nix-build-scrypted-0.137.0.drv-0/source/server/node_modules/@scrypted/node-pty/[eval]'
scrypted> npm error   ]
scrypted> npm error }
scrypted> npm error
scrypted> npm error Node.js v20.18.1
scrypted> npm error gyp: Call to 'node -p "require('node-addon-api').targets"' returned exit status 1 while in binding.gyp. while trying to load binding.gyp
scrypted> npm error gyp ERR! configure error
scrypted> npm error gyp ERR! stack Error: `gyp` failed with exit code: 1
scrypted> npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp/lib/configure.js:297:18)
scrypted> npm error gyp ERR! stack at ChildProcess.emit (node:events:518:28)
scrypted> npm error gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:293:12)
scrypted> npm error gyp ERR! System Darwin 24.3.0
scrypted> npm error gyp ERR! command "/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/bin/node" "/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
scrypted> npm error gyp ERR! cwd /private/tmp/nix-build-scrypted-0.137.0.drv-0/source/server/node_modules/@scrypted/node-pty
scrypted> npm error gyp ERR! node -v v20.18.1
scrypted> npm error gyp ERR! node-gyp -v v10.1.0
scrypted> npm error gyp ERR! not ok
scrypted> npm error A complete log of this run can be found in: /private/tmp/nix-build-scrypted-0.137.0.drv-0/cache/_logs/2025-02-17T16_35_13_665Z-debug-0.log
error: builder for '/nix/store/gs9kyqsmq1q3l0azp26v4xnxx40y4f86-scrypted-0.137.0.drv' failed with exit code 1;
       last 25 log lines:
       > npm error     at runScriptInThisContext (node:internal/vm:209:10)
       > npm error     at node:internal/process/execution:118:14
       > npm error     at [eval]-wrapper:6:24
       > npm error     at runScript (node:internal/process/execution:101:62)
       > npm error     at evalScript (node:internal/process/execution:133:3) {
       > npm error   code: 'MODULE_NOT_FOUND',
       > npm error   requireStack: [
       > npm error     '/private/tmp/nix-build-scrypted-0.137.0.drv-0/source/server/node_modules/@scrypted/node-pty/[eval]'
       > npm error   ]
       > npm error }
       > npm error
       > npm error Node.js v20.18.1
       > npm error gyp: Call to 'node -p "require('node-addon-api').targets"' returned exit status 1 while in binding.gyp. while trying to load binding.gyp
       > npm error gyp ERR! configure error
       > npm error gyp ERR! stack Error: `gyp` failed with exit code: 1
       > npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp/lib/configure.js:297:18)
       > npm error gyp ERR! stack at ChildProcess.emit (node:events:518:28)
       > npm error gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:293:12)
       > npm error gyp ERR! System Darwin 24.3.0
       > npm error gyp ERR! command "/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/bin/node" "/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
       > npm error gyp ERR! cwd /private/tmp/nix-build-scrypted-0.137.0.drv-0/source/server/node_modules/@scrypted/node-pty
       > npm error gyp ERR! node -v v20.18.1
       > npm error gyp ERR! node-gyp -v v10.1.0
       > npm error gyp ERR! not ok
       > npm error A complete log of this run can be found in: /private/tmp/nix-build-scrypted-0.137.0.drv-0/cache/_logs/2025-02-17T16_35_13_665Z-debug-0.log
       For full logs, run 'nix log /nix/store/gs9kyqsmq1q3l0azp26v4xnxx40y4f86-scrypted-0.137.0.drv'.
```
