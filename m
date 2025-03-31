From: "kainctl" <kainctl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Mon, 31 Mar 2025 07:12:04 +0000
Message-ID: <389363.c2765325998@nixpkgs.nixlore.dev>
In-Reply-To: <389363@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#issuecomment-2765325998
X-GitHub-Login: kainctl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I cannot build `logseq` from the PR:
```
last 25 log lines:
       >       at renewReadTxn
       >   (/build/source/packages/amplify/node_modules/lmdb/dist/index.cjs:1937:16)
       >       at LMDBStore.getBinaryFast
       >   (/build/source/packages/amplify/node_modules/lmdb/dist/index.cjs:1431:49)
       >       at LMDBStore.getBinary
       >   (/build/source/packages/amplify/node_modules/lmdb/dist/index.cjs:1524:27)
       >       at LMDBStore.get
       >   (/build/source/packages/amplify/node_modules/lmdb/dist/index.cjs:1537:17)
       >       at LMDBCache.get
       >   (/build/source/packages/amplify/node_modules/@parcel/cache/lib/LMDBCache.js:107:27)
       >       at loadConfig
       >   (/build/source/packages/amplify/node_modules/@parcel/core/lib/worker.js:116:72)
       >       at Object.runTransform
       >   (/build/source/packages/amplify/node_modules/@parcel/core/lib/worker.js:135:22)
       >       at Child.handleRequest
       >   (/build/source/packages/amplify/node_modules/@parcel/workers/lib/child.js:216:34)
       >       at Child.messageListener
       >   (/build/source/packages/amplify/node_modules/@parcel/workers/lib/child.js:108:19)
       >       at ThreadsChild.onMessage
       >   (/build/source/packages/amplify/node_modules/@parcel/workers/lib/child.js:84:12)
       >
       > error Command failed with exit code 1.
       > info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
       > error Command failed with exit code 1.
       > info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
       For full logs, run 'nix log /nix/store/kj5vj40wd00hfz5viva8vskh9gb4kw55-logseq-0.10.9-unstable-2025-03-11.drv'.
```
```
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/ihg8b15cazkcrswyrxhm9blwzz56pm22-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
applying patch /nix/store/snxz9f97yw5f601ggsl3ir5cdrdwh594-hardcode-git-paths.patch
patching file bb.edn
patching file deps.edn
patching file deps/common/bb.edn
patching file deps/db/bb.edn
patching file deps/graph-parser/bb.edn
patching file deps/graph-parser/deps.edn
patching file deps/publishing/bb.edn
applying patch /nix/store/1h5pzn361792w52xf7jkav15pxll4zmj-electron-forge-package-instead-of-make.patch
patching file resources/package.json
applying patch /nix/store/zkjjgfzy6fwbijalxfaqyjzha9g3aw7x-electron-forge-disable-signing.patch
patching file resources/forge.config.js
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Executing yarnConfigHook
Validating consistency between /build/source/yarn.lock and /nix/store/m73f7lwfzy5jyn2i82bfkv5pf241jnpw-logseq-0.10.9-unstable-2025-03-11-yarn-deps-root/yarn.lock
[2K[1G[1myarn config v1.22.22[22m
[2K[1G[32msuccess[39m Set "yarn-offline-mirror" to "/nix/store/m73f7lwfzy5jyn2i82bfkv5pf241jnpw-logseq-0.10.9-unstable-2025-03-11-yarn-deps-root".
[2K[1GDone in 0.03s.
[2K[1G[1myarn install v1.22.22[22m
[2K[1G[2m[1/4][22m Resolving packages...
[1G[0K[2K[1G[2K[1G[2m[2/4][22m Fetching packages...
[2K[1G[2m[3/4][22m Linking dependencies...
[2K[1G[33mwarning[39m " > graphology@0.20.0" has unmet peer dependency "graphology-types@>=0.19.0".
[2K[1G[33mwarning[39m " > pixi-graph-fork@0.2.0" has unmet peer dependency "graphology-types@^0.19.2".
[2K[1G[33mwarning[39m "pixi-graph-fork > pixi-viewport@4.38.0" has incorrect peer dependency "@pixi/display@^6.5.8".
[2K[1G[33mwarning[39m "pixi-graph-fork > pixi-viewport@4.38.0" has incorrect peer dependency "@pixi/interaction@^6.5.8".
[2K[1G[33mwarning[39m "pixi-graph-fork > pixi-viewport@4.38.0" has incorrect peer dependency "@pixi/math@^6.5.8".
[2K[1G[33mwarning[39m "pixi-graph-fork > pixi-viewport@4.38.0" has incorrect peer dependency "@pixi/ticker@^6.5.8".
[2K[1G[33mwarning[39m " > react-resize-context@3.0.0" has unmet peer dependency "prop-types@^15.6.2".
[2K[1G[33mwarning[39m " > react-resize-context@3.0.0" has incorrect peer dependency "react@^16.8.0".
[2K[1G[33mwarning[39m " > react-resize-context@3.0.0" has incorrect peer dependency "react-dom@^16.8.0".
[2K[1G[2m[4/4][22m Rebuilding all packages...
[2K[1G[33mwarning[39m Ignored scripts due to flag.
[2K[1GDone in 14.15s.
patching script interpreter paths in node_modules
node_modules/svgo/bin/svgo: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/atob/bin/atob.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/postcss-cli/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/nan/tools/1to2.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/playwright-core/bin/reinstall_chrome_stable_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_dev_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_stable_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_stable_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_beta_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_beta_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_beta_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_beta_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_stable_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_dev_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/playwright-core/lib/utilsBundleImpl/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/playwright-core/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@capacitor/cli/bin/capacitor: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@capacitor/cli/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@capacitor/cli/node_modules/rimraf/dist/cjs/src/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/codemirror/bin/source-highlight: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/purgecss/bin/purgecss.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/cross-spawn/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/native-run/bin/native-run: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/color-support/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/playwright/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/miller-rabin/bin/miller-rabin: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/stylelint/bin/stylelint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/stylelint/node_modules/autoprefixer/bin/autoprefixer: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/mldoc/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/tailwindcss/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/tailwindcss/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/tailwindcss/node_modules/postcss-import/node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/tailwindcss/node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/is-docker/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/katex/src/metrics/extract_ttfs.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cq82797d65f1h9csazrvr287d7cr8zlv-python3-3.12.9-env/bin/python3"
node_modules/katex/src/metrics/extract_tfms.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cq82797d65f1h9csazrvr287d7cr8zlv-python3-3.12.9-env/bin/python3"
node_modules/katex/src/metrics/format_json.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cq82797d65f1h9csazrvr287d7cr8zlv-python3-3.12.9-env/bin/python3"
node_modules/katex/src/fonts/generate_fonts.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cq82797d65f1h9csazrvr287d7cr8zlv-python3-3.12.9-env/bin/python3"
node_modules/katex/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@babel/traverse/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/es5-ext/_postinstall.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/cross-env/src/bin/cross-env-shell.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/cross-env/src/bin/cross-env.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/cross-env/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/meow/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/jiti/bin/jiti.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/sha.js/bin.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/gonzales-pe/bin/gonzales.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/mini-svg-data-uri/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/normalize-package-data/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/npm-run-all/bin/run-s/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/npm-run-all/bin/npm-run-all/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/npm-run-all/bin/run-p/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/global-agent/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@ionic/utils-subprocess/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/node-pre-gyp/bin/node-pre-gyp: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/node-pre-gyp/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/sucrase/bin/sucrase-node: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/sucrase/bin/sucrase: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@isomorphic-git/lightning-fs/src/superblocktxt.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/tree-kill/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/gulp-cli/bin/gulp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@axe-core/playwright/node_modules/playwright-core/bin/reinstall_chrome_stable_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright-core/bin/reinstall_msedge_dev_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright-core/bin/reinstall_msedge_stable_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright-core/bin/reinstall_chrome_stable_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright-core/bin/reinstall_msedge_beta_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright-core/bin/reinstall_msedge_beta_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright-core/bin/reinstall_chrome_beta_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright-core/bin/reinstall_chrome_beta_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright-core/bin/reinstall_msedge_stable_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright-core/bin/reinstall_msedge_dev_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright-core/lib/utilsBundleImpl/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/@axe-core/playwright/node_modules/playwright-core/lib/cli/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@axe-core/playwright/node_modules/playwright-core/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@axe-core/playwright/node_modules/playwright/node_modules/playwright-core/bin/reinstall_chrome_stable_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright/node_modules/playwright-core/bin/reinstall_msedge_dev_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright/node_modules/playwright-core/bin/reinstall_msedge_stable_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright/node_modules/playwright-core/bin/reinstall_chrome_stable_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright/node_modules/playwright-core/bin/reinstall_msedge_beta_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright/node_modules/playwright-core/bin/reinstall_msedge_beta_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright/node_modules/playwright-core/bin/reinstall_chrome_beta_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright/node_modules/playwright-core/bin/reinstall_chrome_beta_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright/node_modules/playwright-core/bin/reinstall_msedge_stable_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright/node_modules/playwright-core/bin/reinstall_msedge_dev_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@axe-core/playwright/node_modules/playwright/node_modules/playwright-core/lib/utilsBundleImpl/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/@axe-core/playwright/node_modules/playwright/node_modules/playwright-core/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@axe-core/playwright/node_modules/playwright/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@playwright/test/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/pidtree/bin/pidtree.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/gulp/bin/gulp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/specificity/bin/specificity: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/shadow-cljs/cli/runner.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/buffer/bin/update-authors.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/buffer/bin/download-node-tests.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/send-intent/ios/Pods/Target Support Files/Pods-PluginTests/Pods-PluginTests-frameworks.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/autoprefixer/bin/autoprefixer: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/electron/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/marked/bin/marked.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/extract-zip/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
finished yarnConfigHook
/build/source/static /build/source
Executing yarnConfigHook
Validating consistency between /build/source/static/yarn.lock and /nix/store/yhxph0dxm8aiq0368j74zgx1r8wzmmk9-logseq-0.10.9-unstable-2025-03-11-yarn-deps-static-resources/yarn.lock
[2K[1G[1myarn config v1.22.22[22m
[2K[1G[32msuccess[39m Set "yarn-offline-mirror" to "/nix/store/yhxph0dxm8aiq0368j74zgx1r8wzmmk9-logseq-0.10.9-unstable-2025-03-11-yarn-deps-static-resources".
[2K[1GDone in 0.05s.
[2K[1G[1myarn install v1.22.22[22m
[2K[1G[2m[1/4][22m Resolving packages...
[1G[0K[2K[1G[33mwarning[39m Resolution field "string-width@4.2.0" is incompatible with requested version "string-width@^5.1.2"
[1G[0K[2K[1G[33mwarning[39m Resolution field "node-gyp@11.1.0" is incompatible with requested version "node-gyp@^9.0.0"
[2K[1G[33mwarning[39m Resolution field "string-width@4.2.0" is incompatible with requested version "string-width@^4.2.3"
[2K[1G[33mwarning[39m Resolution field "string-width@4.2.0" is incompatible with requested version "string-width@^5.0.0"
[2K[1G[33mwarning[39m Resolution field "string-width@4.2.0" is incompatible with requested version "string-width@^4.2.3"
[2K[1G[33mwarning[39m Resolution field "node-gyp@11.1.0" is incompatible with requested version "node-gyp@^9.0.0"
[2K[1G[33mwarning[39m Resolution field "string-width@4.2.0" is incompatible with requested version "string-width@^5.1.2"
[2K[1G[2K[1G[2m[2/4][22m Fetching packages...
[2K[1G[2m[3/4][22m Linking dependencies...
[2K[1G[33mwarning[39m "electron-builder > app-builder-lib@25.1.8" has unmet peer dependency "electron-builder-squirrel-windows@25.1.8".
[2K[1G[33mwarning[39m "electron-forge-maker-appimage > app-builder-lib@24.13.3" has unmet peer dependency "dmg-builder@24.13.3".
[2K[1G[33mwarning[39m "electron-forge-maker-appimage > app-builder-lib@24.13.3" has unmet peer dependency "electron-builder-squirrel-windows@24.13.3".
[2K[1G[2m[4/4][22m Rebuilding all packages...
[2K[1G[33mwarning[39m Ignored scripts due to flag.
[2K[1GDone in 11.34s.
patching script interpreter paths in node_modules
node_modules/nan/tools/1to2.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/electron-installer-debian/src/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@npmcli/fs/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron/universal/node_modules/@electron/asar/bin/asar.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron/osx-sign/bin/electron-osx-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron/osx-sign/bin/electron-osx-flat.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron/packager/bin/electron-packager.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron/packager/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron/rebuild/lib/src/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron/rebuild/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron/windows-sign/bin/electron-windows-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron/get/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron/asar/bin/asar.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/appdmg/bin/appdmg.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/read-binary-file-arch/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/global-prefix/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/sonic-boom/.husky/pre-commit: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/yarn-or-npm/bin/index.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/yarn-or-npm/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/yarn-or-npm/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/electron-wix-msi/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/is-ci/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/tar/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/image-size/bin/image-size.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-api-version/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/read-config-file/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/read-config-file/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/read-config-file/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/read-config-file/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/prebuild-install/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/dmg-license/bin/dmg-license.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/is-docker/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/iconv-corefoundation/node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/electron-builder/install-app-deps.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/electron-builder/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/node-gyp-build/optional.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-gyp-build/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-gyp-build/build-test.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/cacache/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/cacache/node_modules/rimraf/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/cacache/node_modules/mkdirp/dist/cjs/src/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/tmp/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/config-file-ts/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/execa/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/execa/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/simple-update-notifier/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/get-folder-size/bin/get-folder-size: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/electron-installer-common/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/normalize-package-data/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/pino/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/pino/test/fixtures/ts/transpile.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron-forge/core-utils/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron-forge/core/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron-forge/maker-wix/node_modules/@electron/packager/bin/electron-packager.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron-forge/maker-wix/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron-forge/cli/script/vscode.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@electron-forge/cli/src/electron-forge.ts: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron-forge/cli/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@electron-forge/cli/dist/electron-forge.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/global-agent/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/fastify/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/lzma-native/liblzma-config.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/lzma-native/bin/lzmajs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/lzma-native/node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/lzma-native/liblzma-build.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/node-abi/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-gyp/gyp/pylib/gyp/mac_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cq82797d65f1h9csazrvr287d7cr8zlv-python3-3.12.9-env/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/easy_xml_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cq82797d65f1h9csazrvr287d7cr8zlv-python3-3.12.9-env/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/generator/msvs_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cq82797d65f1h9csazrvr287d7cr8zlv-python3-3.12.9-env/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/win_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cq82797d65f1h9csazrvr287d7cr8zlv-python3-3.12.9-env/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/flock_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cq82797d65f1h9csazrvr287d7cr8zlv-python3-3.12.9-env/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/__init__.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cq82797d65f1h9csazrvr287d7cr8zlv-python3-3.12.9-env/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/MSVSSettings_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cq82797d65f1h9csazrvr287d7cr8zlv-python3-3.12.9-env/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/common_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cq82797d65f1h9csazrvr287d7cr8zlv-python3-3.12.9-env/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/input_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cq82797d65f1h9csazrvr287d7cr8zlv-python3-3.12.9-env/bin/python3"
node_modules/node-gyp/gyp/test_gyp.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cq82797d65f1h9csazrvr287d7cr8zlv-python3-3.12.9-env/bin/python3"
node_modules/node-gyp/gyp/gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/node-gyp/gyp/gyp_main.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cq82797d65f1h9csazrvr287d7cr8zlv-python3-3.12.9-env/bin/python3"
node_modules/node-gyp/bin/node-gyp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-gyp/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-gyp/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-gyp/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-gyp/node_modules/rimraf/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-gyp/node_modules/rimraf/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-gyp/node_modules/mkdirp/dist/cjs/src/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/minipass-fetch/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/minipass-fetch/node_modules/rimraf/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/app-builder-lib/node_modules/@electron/osx-sign/bin/electron-osx-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/app-builder-lib/node_modules/@electron/osx-sign/bin/electron-osx-flat.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/app-builder-lib/node_modules/@electron/rebuild/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/app-builder-lib/node_modules/@electron/rebuild/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/app-builder-lib/node_modules/node-api-version/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/app-builder-lib/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/app-builder-lib/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/ejs/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/thread-stream/test/ts/transpile.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/thread-stream/.husky/pre-commit: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/better-sqlite3/deps/download.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/electron-forge-maker-appimage/node_modules/@electron/osx-sign/bin/electron-osx-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/electron-forge-maker-appimage/node_modules/@electron/osx-sign/bin/electron-osx-flat.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/electron-forge-maker-appimage/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/electron-forge-maker-appimage/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/jake/bin/bash_completion.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/jake/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/electron-installer-dmg/bin/electron-installer-dmg.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/electron-installer-redhat/src/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/electron/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/electron/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/asar/bin/asar.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rc/cli.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/postject/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/pino-abstract-transport/.husky/pre-commit: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/extract-zip/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
finished yarnConfigHook
/build/source
/build/source/packages/amplify /build/source
Executing yarnConfigHook
Validating consistency between /build/source/packages/amplify/yarn.lock and /nix/store/i8lhxb1fvhnx5j4spxdf7fvzj8mp4p3r-logseq-0.10.9-unstable-2025-03-11-yarn-deps-amplify/yarn.lock
[2K[1G[1myarn config v1.22.22[22m
[2K[1G[32msuccess[39m Set "yarn-offline-mirror" to "/nix/store/i8lhxb1fvhnx5j4spxdf7fvzj8mp4p3r-logseq-0.10.9-unstable-2025-03-11-yarn-deps-amplify".
[2K[1GDone in 0.03s.
[2K[1G[1myarn install v1.22.22[22m
[2K[1G[2m[1/4][22m Resolving packages...
[1G[0K[2K[1G[2K[1G[2m[2/4][22m Fetching packages...
[2K[1G[2m[3/4][22m Linking dependencies...
[2K[1G[33mwarning[39m "aws-amplify > @aws-amplify/analytics > @aws-sdk/client-firehose > @aws-sdk/middleware-retry > react-native-get-random-values@1.8.0" has unmet peer dependency "react-native@>=0.56".
[2K[1G[33mwarning[39m " > aws-amplify-react@5.1.43" has unmet peer dependency "@aws-amplify/analytics@3.x.x".
[2K[1G[33mwarning[39m " > aws-amplify-react@5.1.43" has unmet peer dependency "@aws-amplify/api@3.x.x".
[2K[1G[33mwarning[39m " > aws-amplify-react@5.1.43" has unmet peer dependency "@aws-amplify/auth@3.x.x".
[2K[1G[33mwarning[39m " > aws-amplify-react@5.1.43" has unmet peer dependency "@aws-amplify/core@3.x.x".
[2K[1G[33mwarning[39m " > aws-amplify-react@5.1.43" has unmet peer dependency "@aws-amplify/interactions@3.x.x".
[2K[1G[33mwarning[39m " > aws-amplify-react@5.1.43" has unmet peer dependency "@aws-amplify/storage@3.x.x".
[2K[1G[33mwarning[39m " > aws-amplify-react@5.1.43" has unmet peer dependency "@aws-amplify/ui@2.x.x".
[2K[1G[33mwarning[39m " > aws-amplify-react@5.1.43" has unmet peer dependency "@aws-amplify/xr@2.x.x".
[2K[1G[33mwarning[39m "aws-amplify-react > qrcode.react@0.8.0" has incorrect peer dependency "react@^15.5.3 || ^16.0.0".
[2K[1G[2m[4/4][22m Rebuilding all packages...
[2K[1G[33mwarning[39m Ignored scripts due to flag.
[2K[1GDone in 11.44s.
patching script interpreter paths in node_modules
node_modules/svgo/bin/svgo: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/terser/bin/terser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/terser/bin/uglifyjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/msgpackr-extract/bin/download-prebuilds.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/msgpackr-extract/node_modules/node-gyp-build-optional-packages/optional.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/msgpackr-extract/node_modules/node-gyp-build-optional-packages/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/msgpackr-extract/node_modules/node-gyp-build-optional-packages/build-test.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/fast-xml-parser/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/lmdb/node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/uuid/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/detect-libc/bin/detect-libc.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/maplibre-gl/build/release-notes.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/maplibre-gl/build/check-bundle-size.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/maplibre-gl/src/style-spec/bin/gl-style-migrate: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/maplibre-gl/src/style-spec/bin/gl-style-format: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/maplibre-gl/src/style-spec/bin/gl-style-validate: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/maplibre-gl/src/style-spec/bin/gl-style-composite: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-gyp-build-optional-packages/optional.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-gyp-build-optional-packages/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-gyp-build-optional-packages/build-test.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-gyp-build/optional.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-gyp-build/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-gyp-build/build-test.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@swc/helpers/scripts/generator.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/@swc/helpers/scripts/gen.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/qrcode/bin/qrcode: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/ulid/bin/cli.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/parcel/src/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/parcel/lib/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/mapbox-gl/build/run-node: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/mapbox-gl/build/run-tap: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/mapbox-gl/build/check-bundle-size.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/mapbox-gl/src/style-spec/bin/gl-style-migrate: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/mapbox-gl/src/style-spec/bin/gl-style-format: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/mapbox-gl/src/style-spec/bin/gl-style-validate: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/mapbox-gl/src/style-spec/bin/gl-style-composite: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-rewind/geojson-rewind: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-normalize/geojson-normalize: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/bin/geojson-extent: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/examples/wc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/examples/cat: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/examples/rot13: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/examples/grep: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/examples/pass: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/examples/yes1m: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/examples/zeroes: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/test/csv2json: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/test/cat-line-parser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/test/cat-fixed-reader: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/test/empty-read: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/test/wc-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/test/wc-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/test/hello: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/test/cat-pipe: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/test/cat-reader: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/test/cat-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/test/cat-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/test/cat-reader-writer: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@mapbox/geojson-extent/node_modules/rw/test/empty-write: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/pbf/bin/pbf: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/amazon-cognito-identity-js/node_modules/buffer/bin/update-authors.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/amazon-cognito-identity-js/node_modules/buffer/bin/download-node-tests.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/traverse/examples/stringify.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@aws-sdk/client-pinpoint/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@aws-sdk/client-sts/node_modules/fast-xml-parser/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@aws-sdk/client-sts/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@aws-sdk/client-lex-runtime-service/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@aws-sdk/client-location/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@aws-sdk/client-sso/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@aws-sdk/client-lex-runtime-v2/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rw/test/encode-object-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rw/test/encoding-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rw/test/encode-string-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rw/test/run-tests: interpreter directive changed from "#!/bin/bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/rw/test/wc-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rw/test/write-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rw/test/wc-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rw/test/cat-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rw/test/encode-object-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rw/test/encoding-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rw/test/cat-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rw/test/encode-string-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rw/test/write-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/style-dictionary/examples/complete/ios/Demo/Pods/Target Support Files/Pods-StyleDictionary_Demo/Pods-StyleDictionary_Demo-resources.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/style-dictionary/examples/complete/ios/Demo/Pods/Target Support Files/Pods-StyleDictionary_Demo/Pods-StyleDictionary_Demo-frameworks.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/style-dictionary/examples/complete/android/gradlew: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash"
node_modules/style-dictionary/bin/style-dictionary: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
finished yarnConfigHook
/build/source
/build/source/tldraw /build/source
Executing yarnConfigHook
Validating consistency between /build/source/tldraw/yarn.lock and /nix/store/9wg1k2crfj9371agbn4whq4fp5b2qns7-logseq-0.10.9-unstable-2025-03-11-yarn-deps-tldraw/yarn.lock
[2K[1G[1myarn config v1.22.22[22m
[2K[1G[32msuccess[39m Set "yarn-offline-mirror" to "/nix/store/9wg1k2crfj9371agbn4whq4fp5b2qns7-logseq-0.10.9-unstable-2025-03-11-yarn-deps-tldraw".
[2K[1GDone in 0.04s.
[2K[1G[1myarn install v1.22.22[22m
[2K[1G[2m[1/4][22m Resolving packages...
[1G[0K[2K[1G[2K[1G[2m[2/4][22m Fetching packages...
[2K[1G[2m[3/4][22m Linking dependencies...
[2K[1G[33mwarning[39m " > @tldraw/react@2.0.0-alpha.1" has unmet peer dependency "react@>=16.8  || ^17.0".
[2K[1G[33mwarning[39m " > @tldraw/react@2.0.0-alpha.1" has unmet peer dependency "react-dom@^16.8 || ^17.0".
[2K[1G[33mwarning[39m " > @tldraw/logseq@0.0.0-dev" has unmet peer dependency "react@^16.8.0 || ^17.0.0 || ^18.0.0".
[2K[1G[33mwarning[39m " > @tldraw/logseq@0.0.0-dev" has unmet peer dependency "react-dom@^16.8.0 || ^17.0.0 || ^18.0.0".
[2K[1G[33mwarning[39m "workspace-aggregator-988222df-87e4-4aa2-9228-aa3f2f7948c4 > @tldraw/core > @use-gesture/react@10.2.22" has unmet peer dependency "react@>= 16.8.0".
[2K[1G[33mwarning[39m "workspace-aggregator-988222df-87e4-4aa2-9228-aa3f2f7948c4 > @tldraw/core > mobx-react-lite@3.4.0" has unmet peer dependency "react@^16.8.0 || ^17 || ^18".
[2K[1G[33mwarning[39m "workspace-aggregator-988222df-87e4-4aa2-9228-aa3f2f7948c4 > @tldraw/demo > @babel/plugin-proposal-decorators@7.20.2" has unmet peer dependency "@babel/core@^7.0.0-0".
[2K[1G[33mwarning[39m "workspace-aggregator-988222df-87e4-4aa2-9228-aa3f2f7948c4 > @tldraw/demo > @babel/plugin-proposal-decorators > @babel/helper-create-class-features-plugin@7.20.2" has unmet peer dependency "@babel/core@^7.0.0".
[2K[1G[33mwarning[39m "workspace-aggregator-988222df-87e4-4aa2-9228-aa3f2f7948c4 > @tldraw/demo > @babel/plugin-proposal-decorators > @babel/plugin-syntax-decorators@7.19.0" has unmet peer dependency "@babel/core@^7.0.0-0".
[2K[1G[2m[4/4][22m Rebuilding all packages...
[2K[1G[33mwarning[39m Ignored scripts due to flag.
[2K[1GDone in 13.58s.
patching script interpreter paths in node_modules
node_modules/concurrently/dist/bin/concurrently.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/cross-spawn/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/polished/.husky/pre-commit: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/polished/.husky/post-commit: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/pretty-quick/bin/pretty-quick.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/esbuild-windows-arm64/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/miller-rabin/bin/miller-rabin: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/lint-staged/bin/lint-staged.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/tailwindcss/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@babel/template/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@babel/core/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@babel/core/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@babel/helper-compilation-targets/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@babel/helper-compilation-targets/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@babel/helper-compilation-targets/node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/sha.js/bin.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/tsconfig-replace-paths/dist/commonjs/index.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/prettier/bin-prettier.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/esbuild-android-64/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/sucrase/bin/sucrase-node: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/sucrase/bin/sucrase: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/zx/build/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/zx/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/tree-kill/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/esbuild-windows-64/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/acorn-node/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/pidtree/bin/pidtree.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/esbuild-windows-32/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/shadow-cljs/cli/runner.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/buffer/bin/update-authors.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
node_modules/buffer/bin/download-node-tests.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/detective/bin/detective.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/autoprefixer/bin/autoprefixer: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/@esbuild/android-arm/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/uvu/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/fx/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/ps-tree/bin/ps-tree.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
finished yarnConfigHook
/build/source/tldraw/apps/tldraw-logseq /build/source/tldraw /build/source
Executing yarnConfigHook
Validating consistency between /build/source/tldraw/apps/tldraw-logseq/yarn.lock and /nix/store/9wg1k2crfj9371agbn4whq4fp5b2qns7-logseq-0.10.9-unstable-2025-03-11-yarn-deps-tldraw/yarn.lock
[2K[1G[1myarn config v1.22.22[22m
[2K[1G[32msuccess[39m Set "yarn-offline-mirror" to "/nix/store/9wg1k2crfj9371agbn4whq4fp5b2qns7-logseq-0.10.9-unstable-2025-03-11-yarn-deps-tldraw".
[2K[1GDone in 0.05s.
[2K[1G[1myarn install v1.22.22[22m
[2K[1G[2m[1/4][22m Resolving packages...
[1G[0K[2K[1G[2K[1G[2m[2/4][22m Fetching packages...
[2K[1G[2m[3/4][22m Linking dependencies...
[2K[1G[33mwarning[39m " > @tldraw/react@2.0.0-alpha.1" has unmet peer dependency "react@>=16.8  || ^17.0".
[2K[1G[33mwarning[39m " > @tldraw/react@2.0.0-alpha.1" has unmet peer dependency "react-dom@^16.8 || ^17.0".
[2K[1G[33mwarning[39m " > @tldraw/logseq@0.0.0-dev" has unmet peer dependency "react@^16.8.0 || ^17.0.0 || ^18.0.0".
[2K[1G[33mwarning[39m " > @tldraw/logseq@0.0.0-dev" has unmet peer dependency "react-dom@^16.8.0 || ^17.0.0 || ^18.0.0".
[2K[1G[33mwarning[39m "workspace-aggregator-a9231007-fcf5-4ce0-a75d-1b5bdfe05105 > @tldraw/core > @use-gesture/react@10.2.22" has unmet peer dependency "react@>= 16.8.0".
[2K[1G[33mwarning[39m "workspace-aggregator-a9231007-fcf5-4ce0-a75d-1b5bdfe05105 > @tldraw/core > mobx-react-lite@3.4.0" has unmet peer dependency "react@^16.8.0 || ^17 || ^18".
[2K[1G[33mwarning[39m "workspace-aggregator-a9231007-fcf5-4ce0-a75d-1b5bdfe05105 > @tldraw/demo > @babel/plugin-proposal-decorators@7.20.2" has unmet peer dependency "@babel/core@^7.0.0-0".
[2K[1G[33mwarning[39m "workspace-aggregator-a9231007-fcf5-4ce0-a75d-1b5bdfe05105 > @tldraw/demo > @babel/plugin-proposal-decorators > @babel/helper-create-class-features-plugin@7.20.2" has unmet peer dependency "@babel/core@^7.0.0".
[2K[1G[33mwarning[39m "workspace-aggregator-a9231007-fcf5-4ce0-a75d-1b5bdfe05105 > @tldraw/demo > @babel/plugin-proposal-decorators > @babel/plugin-syntax-decorators@7.19.0" has unmet peer dependency "@babel/core@^7.0.0-0".
[2K[1G[2m[4/4][22m Rebuilding all packages...
[2K[1G[33mwarning[39m Ignored scripts due to flag.
[2K[1GDone in 13.99s.
patching script interpreter paths in node_modules
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/tsup/dist/cli-node.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
node_modules/tsup/dist/cli-default.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
finished yarnConfigHook
/build/source/tldraw /build/source
/build/source
patching script interpreter paths in node_modules
patching script interpreter paths in static/node_modules
patching script interpreter paths in packages/amplify/node_modules
patching script interpreter paths in tldraw/node_modules
tldraw/node_modules/concurrently/dist/bin/concurrently.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/cross-spawn/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/polished/.husky/pre-commit: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
tldraw/node_modules/polished/.husky/post-commit: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
tldraw/node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/pretty-quick/bin/pretty-quick.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/esbuild-windows-arm64/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/miller-rabin/bin/miller-rabin: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/lint-staged/bin/lint-staged.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/tailwindcss/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/@babel/template/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/@babel/core/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/@babel/core/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/@babel/helper-compilation-targets/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/@babel/helper-compilation-targets/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/@babel/helper-compilation-targets/node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/sha.js/bin.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/tsconfig-replace-paths/dist/commonjs/index.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/prettier/bin-prettier.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/esbuild-android-64/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/sucrase/bin/sucrase-node: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/sucrase/bin/sucrase: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/zx/build/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/zx/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/tree-kill/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/esbuild-windows-64/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/acorn-node/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/pidtree/bin/pidtree.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/esbuild-windows-32/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/shadow-cljs/cli/runner.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/buffer/bin/update-authors.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
tldraw/node_modules/buffer/bin/download-node-tests.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/detective/bin/detective.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/autoprefixer/bin/autoprefixer: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/@esbuild/android-arm/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/uvu/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/fx/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
tldraw/node_modules/ps-tree/bin/ps-tree.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
patching script interpreter paths in tldraw/apps/tldraw-logseq/node_modules
[2K[1G[1myarn run v1.22.22[22m
[2K[1G[2m$ yarn build[22m
[2K[1G[33mwarning[39m You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
[2K[1G[2m$ yarn --cwd apps/tldraw-logseq build[22m
[2K[1G[33mwarning[39m You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
[2K[1G[2m$ zx build.mjs[22m
$ [92mnpx[39m tsup
CLI Building entry: src/index.ts
CLI Using tsconfig: tsconfig.json
CLI tsup v6.5.0
CLI Using tsup config: /build/source/tldraw/apps/tldraw-logseq/tsup.config.ts
CLI Target: es6
CLI Cleaning output folder
CJS Build start
CJS dist/index.js 1.23 MB
CJS ⚡️ Build success in 247ms
[2K[1GDone in 1.91s.
[2K[1G[1myarn run v1.22.22[22m
[2K[1G[2m$ yarn build:amplify[22m
[2K[1G[33mwarning[39m You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
[2K[1G[2m$ parcel build ./src/amplify.ts --no-source-maps[22m
[0J[0J[?25l[32m⠋[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠙[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠹[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠸[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠼[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠴[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠦[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠧[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠇[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠏[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠋[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠙[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠹[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠸[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠼[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠴[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠦[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠧[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠇[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠏[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠋[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠙[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠹[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠸[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠼[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠴[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠦[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠧[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠇[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠏[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠋[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠙[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠹[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠸[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠼[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠴[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠦[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠧[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠇[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠏[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠋[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠙[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠹[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠸[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠼[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠴[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠦[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠧[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠇[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠏[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠋[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠙[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠹[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠸[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠼[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠴[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠦[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠧[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠇[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠏[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠋[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠙[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠹[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠸[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠼[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠴[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠦[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠧[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠇[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠏[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠋[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠙[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠹[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠸[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠼[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠴[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠦[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠧[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠇[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠏[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠋[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠙[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠹[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠸[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠼[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠴[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠦[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠧[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠇[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠏[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠋[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠙[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠹[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠸[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠼[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠴[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠦[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠧[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠇[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠏[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[?25h
[?25l[32m⠋[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[?25h[33m[1mconsole[22m: Browserslist: caniuse-lite is outdated. Please run:[39m
[33m  npx update-browserslist-db@latest[39m
[33m  Why you should do it regularly: [39m
[33mhttps://github.com/browserslist/update-db#readme[39m
[?25l[32m⠋[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠙[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠹[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠸[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠼[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠴[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠦[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠧[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠇[39m [90m[1mBuilding amplify.ts...[22m[39m
[2K[1G[1A[2K[1G[32m⠏[39m [90m[1mBuilding styles.css...[22m[39m
[2K[1G[1A[2K[1G[32m⠋[39m [90m[1mBuilding index.js...[22m[39m
[2K[1G[1A[2K[1G[32m⠙[39m [90m[1mBuilding index.js...[22m[39m
[2K[1G[1A[2K[1G[32m⠹[39m [90m[1mBuilding index.js...[22m[39m
[2K[1G[1A[2K[1G[32m⠸[39m [90m[1mBuilding index.js...[22m[39m
[2K[1G[1A[2K[1G[32m⠼[39m [90m[1mBuilding index.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠴[39m [90m[1mBuilding withAuthenticator.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠦[39m [90m[1mBuilding index.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠧[39m [90m[1mBuilding index.js...[22m[39m
[2K[1G[1A[2K[1G[32m⠇[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠏[39m [90m[1mBuilding index.js...[22m[39m
[2K[1G[1A[2K[1G[32m⠋[39m [90m[1mBuilding index.js...[22m[39m
[2K[1G[1A[2K[1G[32m⠙[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠹[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠸[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠼[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠴[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠦[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠧[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠇[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠏[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠋[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠙[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠹[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠸[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠼[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠴[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠦[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠧[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠇[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠏[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠋[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠙[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠹[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠸[39m [90m[1mBuilding utils.mjs...[22m[39m
[2K[1G[1A[2K[1G[32m⠼[39m [90m[1mBuilding utils.mjs...[22m[39m
[4A[0J[1A[0J[2K[1G[1A[2K[1G[?25h🚨 [31m[1mBuild failed.[22m[39m

[31m[1mError[22m: MDB_READERS_FULL: Environment maxreaders limit reached[39m

[90m  Error: MDB_READERS_FULL: Environment maxreaders limit reached[39m
[90m      at renewReadTxn [39m
[90m  (/build/source/packages/amplify/node_modules/lmdb/dist/index.cjs:1937:16)[39m
[90m      at LMDBStore.getBinaryFast [39m
[90m  (/build/source/packages/amplify/node_modules/lmdb/dist/index.cjs:1431:49)[39m
[90m      at LMDBStore.getBinary [39m
[90m  (/build/source/packages/amplify/node_modules/lmdb/dist/index.cjs:1524:27)[39m
[90m      at LMDBStore.get [39m
[90m  (/build/source/packages/amplify/node_modules/lmdb/dist/index.cjs:1537:17)[39m
[90m      at LMDBCache.get [39m
[90m  (/build/source/packages/amplify/node_modules/@parcel/cache/lib/LMDBCache.js:107:27)[39m
[90m      at loadConfig [39m
[90m  (/build/source/packages/amplify/node_modules/@parcel/core/lib/worker.js:116:72)[39m
[90m      at Object.runTransform [39m
[90m  (/build/source/packages/amplify/node_modules/@parcel/core/lib/worker.js:135:22)[39m
[90m      at Child.handleRequest [39m
[90m  (/build/source/packages/amplify/node_modules/@parcel/workers/lib/child.js:216:34)[39m
[90m      at Child.messageListener [39m
[90m  (/build/source/packages/amplify/node_modules/@parcel/workers/lib/child.js:108:19)[39m
[90m      at ThreadsChild.onMessage [39m
[90m  (/build/source/packages/amplify/node_modules/@parcel/workers/lib/child.js:84:12)[39m

[?25h[2K[1G[31merror[39m Command failed with exit code 1.
[2K[1G[34minfo[39m Visit [1mhttps://yarnpkg.com/en/docs/cli/run[22m for documentation about this command.
[2K[1G[31merror[39m Command failed with exit code 1.
[2K[1G[34minfo[39m Visit [1mhttps://yarnpkg.com/en/docs/cli/run[22m for documentation about this command.
```
