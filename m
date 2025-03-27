From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-online: 24.04.6-1 -> 24.04.13-2
Date: Thu, 27 Mar 2025 19:17:32 +0000
Message-ID: <393618.c2759159587@nixpkgs.nixlore.dev>
In-Reply-To: <393618@nixpkgs.nixlore.dev>
References: <393618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393618#issuecomment-2759159587
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build for me due to an error in a test:

<pre>
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Skipped...
unpacking source archive /nix/store/xbj7kc9d69i3hdjxil9vl3pj488v4mkz-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/zh5p2dqscan2k89hqpa7byv6bkjxzg4y-fix-file-server-regex.patch
patching file wsd/FileServer.cpp
Hunk #1 succeeded at 1344 (offset 411 lines).
patching script interpreter paths in browser/util/appendwelcome.py browser/util/po2json.py coolwsd-systemplate-setup scripts/build-poco-android.sh scripts/build-samples.py scripts/build-zstd-android.sh scripts/build-zstd-ios.sh scripts/contributors-credit.js scripts/countries.py scripts/create-sbom.py scripts/extract_translator.sh scripts/locorestrings.py scripts/logparse.pl scripts/perf-record-stackcollapse scripts/perftrace.pl scripts/profile-cool scripts/refresh-git-hooks scripts/run-wsdunit scripts/segv-catch.pl scripts/spellcheck_comments.sh scripts/spelling_whitelist.txt scripts/test-ha.pl scripts/translator_credits.sh scripts/undoStatistics.py scripts/unocommands.py scripts/untranslated.py scripts/unused-js-functions.sh scripts/watchdog-cool scripts/weblate-leader-board-parser.py
browser/util/appendwelcome.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
browser/util/po2json.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
coolwsd-systemplate-setup: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
scripts/build-poco-android.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
scripts/build-samples.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
scripts/build-zstd-android.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
scripts/build-zstd-ios.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
scripts/countries.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
scripts/extract_translator.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
scripts/locorestrings.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
scripts/perf-record-stackcollapse: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
scripts/profile-cool: interpreter directive changed from "#! /bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
scripts/refresh-git-hooks: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
scripts/run-wsdunit: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
scripts/spellcheck_comments.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
scripts/translator_credits.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
scripts/unocommands.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
scripts/untranslated.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/f2krmq3iv5nibcvn4rw7nrnrciqprdkh-python3-3.12.9/bin/python3"
scripts/unused-js-functions.sh: interpreter directive changed from "#! /bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
scripts/watchdog-cool: interpreter directive changed from "#! /bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
Executing npmConfigHook
/build/source/browser /build/source
Configuring npm
Validating consistency between /build/source/browser/package-lock.json and /nix/store/agrf8ac3acpf6bzp6mlpzvig97i07q4w-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/agrf8ac3acpf6bzp6mlpzvig97i07q4w-npm-deps
Installing dependencies
[1mnpm[22m [33mwarn[39m [94mEBADENGINE[39m Unsupported engine {
[1mnpm[22m [33mwarn[39m [94mEBADENGINE[39m   package: [32m'shrinkpack@1.0.0-alpha'[39m,
[1mnpm[22m [33mwarn[39m [94mEBADENGINE[39m   required: { node: [32m'&gt;=4.0'[39m, npm: [32m'&lt;=5.8.0'[39m },
[1mnpm[22m [33mwarn[39m [94mEBADENGINE[39m   current: { node: [32m'v22.14.0'[39m, npm: [32m'10.9.2'[39m }
[1mnpm[22m [33mwarn[39m [94mEBADENGINE[39m }
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m inflight@1.0.6: This module is not supported, and leaks memory. Do not use it. Check out lru-cache if you want a good and tested way to coalesce async requests by a key value, which is much more comprehensive and powerful.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m osenv@0.1.5: This package is no longer supported.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m source-map-url@0.4.1: See https://github.com/lydell/source-map-url#deprecated
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m move-concurrently@1.0.1: This package is no longer supported.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m lock-verify@2.2.2: This package is no longer supported.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m rimraf@2.6.3: Rimraf versions prior to v4 are no longer supported
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m figgy-pudding@3.5.2: This module is no longer supported.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @stylelint/postcss-markdown@0.36.2: Use the original unforked package instead: postcss-markdown
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m urix@0.1.0: Please see https://github.com/lydell/urix#deprecated
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m npmlog@4.1.2: This package is no longer supported.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m find-npm-prefix@1.0.2: This package is no longer supported.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m copy-concurrently@1.0.5: This package is no longer supported.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m abab@2.0.6: Use your platform's native atob() and btoa() methods instead
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m debug@4.2.0: Debug versions &gt;=3.2.0 &lt;3.2.7 || &gt;=4 &lt;4.3.1 have a low-severity ReDos regression when used in a Node.js environment. It is recommended you upgrade to 3.2.7 or 4.3.1. (https://github.com/visionmedia/debug/issues/797)
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m resolve-url@0.2.1: https://github.com/lydell/resolve-url#deprecated
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m are-we-there-yet@1.1.7: This package is no longer supported.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m glob@7.2.3: Glob versions prior to v9 are no longer supported
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m source-map-resolve@0.5.3: See https://github.com/lydell/source-map-resolve#deprecated
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m domexception@2.0.1: Use your platform's native DOMException instead
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m glob@7.1.6: Glob versions prior to v9 are no longer supported
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m w3c-hr-time@1.0.2: Use your platform's native performance.now() and performance.timeOrigin.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m socks@1.1.10: If using 2.x branch, please upgrade to at least 2.1.6 to avoid a serious bug with socket data flow and an import issue introduced in 2.1.0
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m fs-write-stream-atomic@1.0.10: This package is no longer supported.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m node-fetch-npm@2.0.4: This module is not used anymore, npm uses minipass-fetch for its fetch implementation now
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m gauge@2.7.4: This package is no longer supported.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @stylelint/postcss-css-in-js@0.37.3: Package no longer supported. Contact Support at https://www.npmjs.com/support for more info.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m eslint@7.0.0: This version is no longer supported. Please see https://eslint.org/version-support for other options.

added 864 packages, and audited 865 packages in 3s

122 packages are looking for funding
  run `npm fund` for details

found [32m[1m0[22m[39m vulnerabilities
patching script interpreter paths in node_modules
node_modules/npm-package-arg/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/npm-pick-manifest/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/normalize-package-data/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/module-deps/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/miller-rabin/bin/miller-rabin: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/lock-verify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/lock-verify/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/jsdom/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/jscpd/bin/jscpd: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/global-prefix/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/escodegen/bin/esgenerate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/escodegen/bin/escodegen.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/autoprefixer/bin/autoprefixer: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/undeclared-identifiers/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/umd/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/uglifycss/uglifycss: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/timers-browserify/example/enroll/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
node_modules/terser/bin/uglifyjsnobundle: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/terser/bin/uglifyjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/specificity/bin/specificity: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/shasum-object/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/sha.js/bin.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/rw/test/write-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/rw/test/write-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/rw/test/wc-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/rw/test/wc-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/rw/test/run-tests: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
node_modules/rw/test/cat-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/rw/test/encoding-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/rw/test/encode-string-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/rw/test/encode-string-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/rw/test/encode-object-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/rw/test/encode-object-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/rw/test/cat-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/rw/test/encoding-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/nan/tools/1to2.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/mime/src/build.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/JSONStream/bin.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/insert-module-globals/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/he/bin/he: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/gonzales-pe/bin/gonzales.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/flat/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/eslint-config-prettier/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/detective/bin/detective.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/deps-sort/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/d3-dsv/bin/json2dsv: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/d3-dsv/bin/dsv2json: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/d3-dsv/bin/dsv2dsv: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/browserify/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/browserify/example/multiple_bundles/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
node_modules/browserify/example/source_maps/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash"
node_modules/browser-pack/bin/prepublish.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/browser-pack/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/atob/bin/atob.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/stylelint/bin/stylelint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/stylelint/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/shrinkpack/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/pacote/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/pacote/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/mocha/lib/cli/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/mocha/bin/mocha: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/mocha/bin/_mocha: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/mocha/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/@babel/core/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
node_modules/@babel/helper-compilation-targets/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node"
rebuilt dependencies successfully
patching script interpreter paths in node_modules
~/source
Finished npmConfigHook
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
aclocal: warning: couldn't open directory 'm4': No such file or directory
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in '.'.
libtoolize: copying file './ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I m4
autoreconf: running: /nix/store/nq9p9b436sqbsm4v796k06mdp8ggf3rm-autoconf-2.72/bin/autoconf --force
autoreconf: running: /nix/store/nq9p9b436sqbsm4v796k06mdp8ggf3rm-autoconf-2.72/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:7: installing './compile'
configure.ac:7: installing './config.guess'
configure.ac:7: installing './config.sub'
configure.ac:9: installing './install-sh'
configure.ac:9: installing './missing'
Makefile.am: installing './depcomp'
autoreconf: './install-sh' is updated
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/k73bbdamk47hbk5bxrch3h40v9c406lr-collabora-online-24.04.13-2 --disable-setcap --disable-werror --enable-silent-rules --with-lo-path=/nix/store/m29srhlp655kxsrpix6dwxka62b4vkkf-libreoffice-24.04.13-2/lib/collaboraoffice --with-lokit-path=/nix/store/ilm40nvxy8crx98zqymy01ggxwcg9xfs-core/include
configure: WARNING: unrecognized options: --disable-setcap
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking how to print strings... printf
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking whether gcc understands -c and -o together... yes
checking for a sed that does not truncate output... /nix/store/xhql0ilzbiqwnmz4z8y0phk611wynxf2-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/40yifhx34v4g4llrdn3v2ag8w02j10fv-gnugrep-3.11/bin/grep
checking for egrep... /nix/store/40yifhx34v4g4llrdn3v2ag8w02j10fv-gnugrep-3.11/bin/grep -E
checking for fgrep... /nix/store/40yifhx34v4g4llrdn3v2ag8w02j10fv-gnugrep-3.11/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for file... file
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ranlib... ranlib
checking for archiver @FILE support... @
checking for strip... strip
checking for gawk... gawk
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/yh6qg1nsi5h2xblcr67030pz58fsaxx3-coreutils-9.6/bin/dd
checking how to truncate binary pipes... /nix/store/yh6qg1nsi5h2xblcr67030pz58fsaxx3-coreutils-9.6/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld -m elf_x86_64) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking for shl_load... no
checking for shl_load in -ldld... no
checking for dlopen... yes
checking whether a program can dlopen itself... yes
checking whether a statically linked program can dlopen itself... yes
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for a BSD-compatible install... /nix/store/yh6qg1nsi5h2xblcr67030pz58fsaxx3-coreutils-9.6/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/yh6qg1nsi5h2xblcr67030pz58fsaxx3-coreutils-9.6/bin/mkdir -p
checking whether make sets $(MAKE)... yes
checking whether make supports the include directive... yes (GNU style)
checking whether make supports nested variables... yes
checking how to create a pax tar archive... gnutar
checking dependency style of gcc... none
checking whether the compiler supports GNU C++... yes
checking whether g++ accepts -g... yes
checking for g++ option to enable C++11 features... none needed
checking how to run the C++ preprocessor... g++ -E
checking for ld used by g++... ld -m elf_x86_64
checking if the linker (ld -m elf_x86_64) is GNU ld... yes
checking whether the g++ linker (ld -m elf_x86_64) supports shared libraries... yes
checking for g++ option to produce PIC... -fPIC -DPIC
checking if g++ PIC flag -fPIC -DPIC works... yes
checking if g++ static flag -static works... no
checking if g++ supports -c -o file.o... yes
checking if g++ supports -c -o file.o... (cached) yes
checking whether the g++ linker (ld -m elf_x86_64) supports shared libraries... yes
checking dynamic linker characteristics... (cached) GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking dependency style of g++... none
checking for gcc... (cached) gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to enable C11 features... (cached) none needed
checking whether gcc understands -c and -o together... (cached) yes
checking whether ln -s works... yes
checking for lxml for python3... yes
checking for polib for python3... yes
checking for the need of -latomic... no
checking whether to enable debug build... no (Release build)
checking if ssl verification is enabled by default... true
checking for vendor... not set, using nixbld
checking for custom icon theme... no
checking whether to turn warnings to errors... no
checking whether to use extra compiler hardening flags... yes
checking whether gcc supports -grecord-gcc-switches... yes
checking whether gcc supports -D_FORTIFY_SOURCE=2... yes
checking whether gcc supports -D_GLIBCXX_ASSERTIONS... yes
checking whether gcc supports -fstack-protector-strong... yes
checking whether gcc supports -fstack-clash-protection... yes
checking whether gcc supports -fcf-protection... yes
checking whether code-coverage is enabled... no
checking whether to build fuzzers... no
checking whether to turn sanitizers on... no
checking whether g++ supports C++20... yes (-std=c++20)
checking whether the compiler is clang... no
checking for LibreOffice path... found
checking whether to run tests against a LibreOffice... yes
checking for library containing dlopen... none required
checking pkg-config is at least version 0.9.0... yes
checking for libpng... yes
checking for zlib... yes
checking for libzstd &gt;= 1.4.0... yes
checking for cppunit... yes
checking for library containing cap_get_proc... -lcap
checking if this is a mobile app... no
checking whether gcc has AVX2 SIMD support... yes
checking whether we have perf counter support... checking for pfm_initialize in -lpfm... no
no
checking for security/pam_appl.h... yes
checking for pam_start in -lpam... yes
checking whether to build with support public key... no
checking for LibreOfficeKit/LibreOfficeKit.h... yes
checking for Poco/Net/WebSocket.h... yes
checking for linux/seccomp.h... yes
checking for openssl... yes
checking whether OpenSSL is recent enough... yes
checking POCO version... OK
checking if we need to link with -lpcre... no
checking for node... /nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/node
checking for npm... /nix/store/bmakyv5ip1wc9jk155glzdw4vnnrym04-nodejs-22.14.0/bin/npm
checking whether to build a clang plugin... no
checking for ppoll... yes
checking for URL of online help... default: https://help.collaboraoffice.com/help.html?
checking for allowed languages for Writing Aids... de_DE en_GB en_US es_ES fr_FR it nl pt_BR pt_PT ru
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating cypress_test/Makefile
config.status: creating gtk/Makefile
config.status: creating wasm/Makefile
config.status: creating test/Makefile
config.status: creating browser/Makefile
config.status: creating browser/l10n/Makefile
config.status: creating browser/npm-shrinkwrap.json
config.status: creating coolwsd.spec
config.status: creating coolwsd.xml
config.status: creating debian/coolwsd.postinst
config.status: creating test/run_unit.sh
config.status: creating test/run_unit_standalone.sh
config.status: creating jsstress
config.status: creating config_unused.h
config.status: creating config.h
config.status: creating config_version.h
config.status: executing libtool commands
config.status: executing depfiles commands
configure: WARNING: unrecognized options: --disable-setcap

Configuration:
    LOKit path                /nix/store/ilm40nvxy8crx98zqymy01ggxwcg9xfs-core/include
    LO path                   /nix/store/m29srhlp655kxsrpix6dwxka62b4vkkf-libreoffice-24.04.13-2/lib/collaboraoffice
    LO integration tests      test against /nix/store/m29srhlp655kxsrpix6dwxka62b4vkkf-libreoffice-24.04.13-2/lib/collaboraoffice
    SSL support               ssl enabled. cert verification: true
    Debug & low security      secure mode: product build
    Experimental features     disabled by default
    Test assertion logging    disabled
    Uglification and bundling using uglified bundled JS and CSS
    Anonymization             anonymization of user-data is disabled
    Browsersync               disabled: copy files to the target directory
    cypress                   cypress is disabled
    C++ compiler flags        -g -O2 -Wall -Wextra -Woverloaded-virtual -Wshadow -Wundef  -grecord-gcc-switches -Wp,-U_FORTIFY_SOURCE,-D_FORTIFY_SOURCE=2 -Wp,-D_GLIBCXX_ASSERTIONS -fstack-protector-strong -fstack-clash-protection -fcf-protection -std=c++20
    Code-Coverage             Code-Coverage is disabled

    $ make # to compile
    $ make run # to start coolwsd
    $ make sync-writer|calc|impress # to start browsersync with specified app

Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash
/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash: line 1: git: command not found
/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash: line 1: git: command not found
make  all-recursive
make[1]: Entering directory '/build/source'
/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash: line 1: git: command not found
/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash: line 1: git: command not found
Making all in .
make[2]: Entering directory '/build/source'
/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash: line 1: git: command not found
/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash: line 1: git: command not found
  CXX      kit/ChildSession.o
  CXX      kit/ForKit.o
  CXX      kit/Kit.o
  CXX      kit/KitWebSocket.o
  CXX      common/FileUtil.o
  CXX      common/JailUtil.o
  CXX      common/Log.o
  CXX      common/Protocol.o
  CXX      common/StringVector.o
  CXX      common/Session.o
  CXX      common/Seccomp.o
  CXX      common/MobileApp.o
  CXX      common/TraceEvent.o
  CXX      common/SigUtil.o
  CXX      common/SpookyV2.o
  CXX      common/Unit.o
  CXX      common/Uri.o
  CXX      common/Util.o
  CXX      common/Util-server.o
  CXX      common/ConfigUtil.o
  CXX      common/Authorization.o
  CXX      common/CommandControl.o
  CXX      common/Simd.o
  CXX      common/CoolMount.o
  CXX      kit/KitQueue.o
  CXX      kit/LogUI.o
  CXX      net/DelaySocket.o
  CXX      net/HttpRequest.o
  CXX      net/HttpHelper.o
  CXX      net/NetUtil.o
[01m[Knet/NetUtil.cpp:[m[K In member function '[01m[Kbool net::HostEntry::[01;32m[KisLocalhost[m[K() const[m[K':
[01m[Knet/NetUtil.cpp:295:65:[m[K [01;35m[Kwarning: [m[K'[01m[Kusing Poco::Net::NetworkInterface::NetworkInterfaceList = using Poco::Net::NetworkInterface::List = class std::vector&lt;Poco::Net::NetworkInterface&gt;[m[K' is deprecated:  [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  295 |         const Poco::Net::NetworkInterface::NetworkInterfaceList [01;35m[Klist[m[K =
      |                                                                 [01;35m[K^~~~[m[K
In file included from [01m[Knet/NetUtil.cpp:26[m[K:
[01m[K/nix/store/j00j4p6zh7pxzhsw44pvb98yqsil3w0s-poco-1.14.1-dev/include/Poco/Net/NetworkInterface.h:64:15:[m[K [01;36m[Knote: [m[Kdeclared here
   64 |         using [01;36m[KNetworkInterfaceList[m[K  POCO_DEPRECATED("") = List;
      |               [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
  CXX      net/Socket.o
  CXX      wsd/Exceptions.o
  CXX      net/Ssl.o
  CXX      kit/forkit-main.o
  CC       kit/libsimd_a-DeltaSimd.o
  AR       libsimd.a
ar: `u' modifier ignored since `D' is the default (see `U')
  CXXLD    coolforkit-caps
  CXXLD    coolforkit-ns
  CXX      tools/mount.o
  CXXLD    coolmount
  CXX      tools/coolstress-Stress.o
  CXX      common/coolstress-DummyTraceEventEmitter.o
  CXX      common/coolstress-FileUtil.o
  CXX      common/coolstress-JailUtil.o
  CXX      common/coolstress-Log.o
  CXX      common/coolstress-Protocol.o
  CXX      common/coolstress-StringVector.o
  CXX      common/coolstress-Session.o
  CXX      common/coolstress-Seccomp.o
  CXX      common/coolstress-MobileApp.o
  CXX      common/coolstress-TraceEvent.o
  CXX      common/coolstress-SigUtil.o
  CXX      common/coolstress-SpookyV2.o
  CXX      common/coolstress-Unit.o
  CXX      common/coolstress-Uri.o
  CXX      common/coolstress-Util.o
  CXX      common/coolstress-Util-server.o
  CXX      common/coolstress-ConfigUtil.o
  CXX      common/coolstress-Authorization.o
  CXX      common/coolstress-CommandControl.o
  CXX      common/coolstress-Simd.o
  CXX      common/coolstress-CoolMount.o
  CXX      kit/coolstress-KitQueue.o
  CXX      kit/coolstress-LogUI.o
  CXX      net/coolstress-DelaySocket.o
  CXX      net/coolstress-HttpRequest.o
  CXX      net/coolstress-HttpHelper.o
  CXX      net/coolstress-NetUtil.o
[01m[Knet/NetUtil.cpp:[m[K In member function '[01m[Kbool net::HostEntry::[01;32m[KisLocalhost[m[K() const[m[K':
[01m[Knet/NetUtil.cpp:295:65:[m[K [01;35m[Kwarning: [m[K'[01m[Kusing Poco::Net::NetworkInterface::NetworkInterfaceList = using Poco::Net::NetworkInterface::List = class std::vector&lt;Poco::Net::NetworkInterface&gt;[m[K' is deprecated:  [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  295 |         const Poco::Net::NetworkInterface::NetworkInterfaceList [01;35m[Klist[m[K =
      |                                                                 [01;35m[K^~~~[m[K
In file included from [01m[Knet/NetUtil.cpp:26[m[K:
[01m[K/nix/store/j00j4p6zh7pxzhsw44pvb98yqsil3w0s-poco-1.14.1-dev/include/Poco/Net/NetworkInterface.h:64:15:[m[K [01;36m[Knote: [m[Kdeclared here
   64 |         using [01;36m[KNetworkInterfaceList[m[K  POCO_DEPRECATED("") = List;
      |               [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
  CXX      net/coolstress-Socket.o
  CXX      wsd/coolstress-Exceptions.o
  CXX      net/coolstress-Ssl.o
  CXXLD    coolstress
  CXX      tools/Tool.o
  CXXLD    coolconvert
  CXX      tools/Config.o
  CXX      tools/ConfigMigrationAssistant.o
  CXX      common/Crypto.o
  CXX      common/DummyTraceEventEmitter.o
  CXXLD    coolconfig
  CXX      wsd/Admin.o
  CXX      wsd/AdminModel.o
  CXX      wsd/Auth.o
  CXX      wsd/CacheUtil.o
  CXX      wsd/COOLWSD.o
  CXX      wsd/ClientRequestDispatcher.o
  CXX      wsd/ClientSession.o
  CXX      wsd/DocumentBroker.o
  CXX      wsd/FileServer.o
  CXX      wsd/FileServerUtil.o
  CXX      wsd/HostUtil.o
  CXX      wsd/ProofKey.o
  CXX      wsd/ProxyProtocol.o
  CXX      wsd/ProxyRequestHandler.o
  CXX      wsd/QuarantineUtil.o
  CXX      wsd/RemoteConfig.o
  CXX      wsd/RequestDetails.o
  CXX      wsd/RequestVettingStation.o
  CXX      wsd/ServerAuditUtil.o
  CXX      wsd/SpecialBrokers.o
  CXX      wsd/Storage.o
  CXX      wsd/TileCache.o
  CXX      wsd/wopi/CheckFileInfo.o
  CXX      wsd/wopi/StorageConnectionManager.o
  CXX      wsd/wopi/WopiProxy.o
  CXX      wsd/wopi/WopiStorage.o
  CXX      wsd/coolwsd-fork.o
  CXXLD    coolwsd
  CXX      net/clientnb.o
  CXXLD    clientnb
  CXX      tools/Connect.o
  CXXLD    connect
  CXX      tools/KitClient.o
  CXXLD    lokitclient
  CXX      tools/map.o
  CXXLD    coolmap
  CXX      tools/Benchmark.o
  CXXLD    coolbench
  CXX      tools/WebSocketDump.o
  CXXLD    coolsocketdump
  SBOM     collabora-online-sbom.spdx.json
/build/source/scripts/create-sbom.py:56: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
  sbom_data["creationInfo"]["created"] = datetime.utcnow().strftime("%Y-%m-%dT%H:%M:%SZ")
Cleaning up...
[0;34mwsd-05664-05664 2025-03-27 18:49:33.098874 +0000 [ coolwsd ] INF  Initializing wsd. Local time: Thu 2025-03-27 18:49:33 +0000. Log level is [8]| common/Log.cpp:686[0m
[0;34mwsd-05664-05664 2025-03-27 18:49:33.098892 +0000 [ coolwsd ] INF  Initializing coolwsd 24.04.13.2 server []. Experimental features are disabled.| wsd/COOLWSD.cpp:1467[0m
[0;34mwsd-05664-05664 2025-03-27 18:49:33.100031 +0000 [ coolwsd ] INF  Loaded config file [/build/source/coolwsd.xml] (non-default values):
	cache_files.expiry_min: 1000
	cache_files.path:
	logging.anonymize.anonymize_user_data: false
	logging.level: trace
	logging_ui_cmd.merge_display_end_time: true
	storage.ssl.enable:
	user_interface.brandProductURL: https://www.collaboraonline.com
| wsd/COOLWSD.cpp:1476[0m
[0;34mwsd-05664-05664 2025-03-27 18:49:33.100039 +0000 [ coolwsd ] INF  Anonymization of user-data is configurable.| wsd/COOLWSD.cpp:1545[0m
[0;34mwsd-05664-05664 2025-03-27 18:49:33.100070 +0000 [ coolwsd ] INF  Anonymization of user-data is disabled.| wsd/COOLWSD.cpp:1592[0m
[0;34mwsd-05664-05664 2025-03-27 18:49:33.100078 +0000 [ coolwsd ] INF  SSL support: SSL is enabled.| wsd/COOLWSD.cpp:1639[0m
[0;34mwsd-05664-05664 2025-03-27 18:49:33.100079 +0000 [ coolwsd ] INF  SSL support: termination is disabled.| wsd/COOLWSD.cpp:1640[0m
[0;36mwsd-05664-05664 2025-03-27 18:49:33.100084 +0000 [ coolwsd ] DBG  Setting envar PDFIMPORT_RESOLUTION_DPI=96 per config per_document.pdf_resolution_dpi| wsd/COOLWSD.cpp:1667[0m
[0;34mwsd-05664-05664 2025-03-27 18:49:33.100093 +0000 [ coolwsd ] INF  Cleaning up childroot directory [/build/source/jails].| common/JailUtil.cpp:336[0m
[0;37mwsd-05664-05664 2025-03-27 18:49:33.100110 +0000 [ coolwsd ] TRC  Directory [/build/source/jails] is not a jail directory or doesn't exist.| common/JailUtil.cpp:341[0m
[0;34mwsd-05664-05664 2025-03-27 18:49:33.100112 +0000 [ coolwsd ] INF  Forced Exit with code: 0| common/Util.cpp:723[0m
mkdir -p /build/source/jails
Cleaning up...
Security: coolmount incorrect user-name, other than 'cool'
Aborting.
[0;34mwsd-05667-05667 2025-03-27 18:49:33.178689 +0000 [ coolwsd ] INF  Initializing wsd. Local time: Thu 2025-03-27 18:49:33 +0000. Log level is [8]| common/Log.cpp:686[0m
[0;34mwsd-05667-05667 2025-03-27 18:49:33.178703 +0000 [ coolwsd ] INF  Initializing coolwsd 24.04.13.2 server []. Experimental features are disabled.| wsd/COOLWSD.cpp:1467[0m
[0;34mwsd-05667-05667 2025-03-27 18:49:33.180037 +0000 [ coolwsd ] INF  Loaded config file [/build/source/coolwsd.xml] (non-default values):
	cache_files.expiry_min: 1000
	cache_files.path:
	logging.anonymize.anonymize_user_data: false
	logging.level: trace
	logging_ui_cmd.merge_display_end_time: true
	storage.ssl.enable:
	user_interface.brandProductURL: https://www.collaboraonline.com
| wsd/COOLWSD.cpp:1476[0m
[0;34mwsd-05667-05667 2025-03-27 18:49:33.180046 +0000 [ coolwsd ] INF  Anonymization of user-data is configurable.| wsd/COOLWSD.cpp:1545[0m
[0;34mwsd-05667-05667 2025-03-27 18:49:33.180084 +0000 [ coolwsd ] INF  Anonymization of user-data is disabled.| wsd/COOLWSD.cpp:1592[0m
[0;34mwsd-05667-05667 2025-03-27 18:49:33.180096 +0000 [ coolwsd ] INF  SSL support: SSL is enabled.| wsd/COOLWSD.cpp:1639[0m
[0;34mwsd-05667-05667 2025-03-27 18:49:33.180097 +0000 [ coolwsd ] INF  SSL support: termination is disabled.| wsd/COOLWSD.cpp:1640[0m
[0;36mwsd-05667-05667 2025-03-27 18:49:33.180103 +0000 [ coolwsd ] DBG  Setting envar PDFIMPORT_RESOLUTION_DPI=96 per config per_document.pdf_resolution_dpi| wsd/COOLWSD.cpp:1667[0m
[0;34mwsd-05667-05667 2025-03-27 18:49:33.180115 +0000 [ coolwsd ] INF  Cleaning up childroot directory [/build/source/jails].| common/JailUtil.cpp:336[0m
[0;36mwsd-05667-05667 2025-03-27 18:49:33.180153 +0000 [ coolwsd ] DBG  Removing [/build/source/jails/tmp] recursively.| common/FileUtil.cpp:212[0m
[0;36mwsd-05667-05667 2025-03-27 18:49:33.180163 +0000 [ coolwsd ] DBG  Removing [/build/source/jails/linkable] recursively.| common/FileUtil.cpp:212[0m
[0;36mwsd-05667-05667 2025-03-27 18:49:33.180168 +0000 [ coolwsd ] DBG  Unmounting [/build/source/jails]| common/JailUtil.cpp:192[0m
[0;37mwsd-05667-05667 2025-03-27 18:49:33.180175 +0000 [ coolwsd ] TRC  Executing coolmount command: /build/source/coolmount -u -s /build/source/jails| common/JailUtil.cpp:143[0m
[0;36mwsd-05667-05667 2025-03-27 18:49:33.193318 +0000 [ coolwsd ] DBG  Failed to unmount [/build/source/jails]| common/JailUtil.cpp:205[0m
[0;36mwsd-05667-05667 2025-03-27 18:49:33.193341 +0000 [ coolwsd ] DBG  Removing empty directories at [/build/source/jails] recursively| common/FileUtil.cpp:269[0m
[0;34mwsd-05667-05667 2025-03-27 18:49:33.193368 +0000 [ coolwsd ] INF  Forced Exit with code: 0| common/Util.cpp:723[0m
mkdir -p /build/source/cache
if test -s ./coolwsd -a -x ./coolwsd; then echo "Cleaning up..." && ./coolwsd --disable-cool-user-checking --cleanup --o:logging.level=trace || rm -f ./coolwsd; fi
Cleaning up...
[0;34mwsd-05671-05671 2025-03-27 18:49:33.257941 +0000 [ coolwsd ] INF  Initializing wsd. Local time: Thu 2025-03-27 18:49:33 +0000. Log level is [8]| common/Log.cpp:686[0m
[0;34mwsd-05671-05671 2025-03-27 18:49:33.257957 +0000 [ coolwsd ] INF  Initializing coolwsd 24.04.13.2 server []. Experimental features are disabled.| wsd/COOLWSD.cpp:1467[0m
[0;34mwsd-05671-05671 2025-03-27 18:49:33.258952 +0000 [ coolwsd ] INF  Loaded config file [/build/source/coolwsd.xml] (non-default values):
	cache_files.expiry_min: 1000
	cache_files.path:
	logging.anonymize.anonymize_user_data: false
	logging.level: trace
	logging_ui_cmd.merge_display_end_time: true
	storage.ssl.enable:
	user_interface.brandProductURL: https://www.collaboraonline.com
| wsd/COOLWSD.cpp:1476[0m
[0;34mwsd-05671-05671 2025-03-27 18:49:33.258958 +0000 [ coolwsd ] INF  Anonymization of user-data is configurable.| wsd/COOLWSD.cpp:1545[0m
[0;34mwsd-05671-05671 2025-03-27 18:49:33.258986 +0000 [ coolwsd ] INF  Anonymization of user-data is disabled.| wsd/COOLWSD.cpp:1592[0m
[0;34mwsd-05671-05671 2025-03-27 18:49:33.258994 +0000 [ coolwsd ] INF  SSL support: SSL is enabled.| wsd/COOLWSD.cpp:1639[0m
[0;34mwsd-05671-05671 2025-03-27 18:49:33.258995 +0000 [ coolwsd ] INF  SSL support: termination is disabled.| wsd/COOLWSD.cpp:1640[0m
[0;36mwsd-05671-05671 2025-03-27 18:49:33.258999 +0000 [ coolwsd ] DBG  Setting envar PDFIMPORT_RESOLUTION_DPI=96 per config per_document.pdf_resolution_dpi| wsd/COOLWSD.cpp:1667[0m
[0;34mwsd-05671-05671 2025-03-27 18:49:33.259009 +0000 [ coolwsd ] INF  Cleaning up childroot directory [/build/source/jails].| common/JailUtil.cpp:336[0m
[0;37mwsd-05671-05671 2025-03-27 18:49:33.259016 +0000 [ coolwsd ] TRC  Directory [/build/source/jails] is not a jail directory or doesn't exist.| common/JailUtil.cpp:341[0m
[0;34mwsd-05671-05671 2025-03-27 18:49:33.259018 +0000 [ coolwsd ] INF  Forced Exit with code: 0| common/Util.cpp:723[0m
if test "z/build/source/systemplate" != "z"; then \
	chmod u+w -R --silent "/build/source/systemplate"; \
	(rm -rf "/build/source/systemplate" || \
		echo "WARNING: failed to remove the systemplate") && \
	./coolwsd-systemplate-setup "/build/source/systemplate" "/nix/store/m29srhlp655kxsrpix6dwxka62b4vkkf-libreoffice-24.04.13-2/lib/collaboraoffice" && \
	touch /build/source/systemplate/system_stamp; \
fi
./coolwsd-systemplate-setup: line 88: cpio: command not found
cp: cannot stat '/etc/nsswitch.conf': No such file or directory
./coolwsd-systemplate-setup: Failed to link or copy /etc/nsswitch.conf
cp: cannot stat '/etc/resolv.conf': No such file or directory
./coolwsd-systemplate-setup: Failed to link or copy /etc/resolv.conf
cp: cannot stat '/etc/host.conf': No such file or directory
./coolwsd-systemplate-setup: Failed to link or copy /etc/host.conf
cp: cannot stat '/etc/timezone': No such file or directory
./coolwsd-systemplate-setup: Failed to link or copy /etc/timezone
cp: cannot stat '/etc/localtime': No such file or directory
./coolwsd-systemplate-setup: Failed to link or copy /etc/localtime
cp: cannot stat '/usr//share/fonts': No such file or directory
./coolwsd-systemplate-setup: Copying development users's fonts into systemplate
make[2]: Leaving directory '/build/source'
Making all in browser
make[2]: Entering directory '/build/source/browser'
make  all-recursive
make[3]: Entering directory '/build/source/browser'
Making all in .
make[4]: Entering directory '/build/source/browser'
  TSC      typescript_js/admin/src/ModalDialogCreator.js
  TSC      typescript_js/admin/src/integrator/WordBook.js
  TSC      typescript_js/admin/src/integrator/AdminIntegratorSettings.js
  ESLINT   /build/source/browser/release/admin-src.js
  PRETTIER /build/source/browser/release/admin-src.js
Checking for CSS errors...
Uglify cool css files...
  TSC      tscompile.done
  M4       dist/src/layer/tile/TileWorker.js
/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash: line 1: git: command not found
/build/source/scripts/unocommands.py --check /build/source
Checking for obsolete JS build intermediates in this makefile... clean
  ESLINT   /build/source/browser/release/cool-src.js
  PRETTIER /build/source/browser/release/cool-src.js
Bundling cool...
  M4       /build/source/browser/release/cool-src.js
  M4       dist/bundle.js
Uglify cool js files...
Uglify global.js file...
  ECHO     /build/source/browser/release/COOL_JS.m4.jslist
  CMP      /build/source/browser/release/COOL_JS.m4.jslist
  M4       dist/cool.html
build cool completed
make[4]: Leaving directory '/build/source/browser'
Making all in l10n
make[4]: Entering directory '/build/source/browser/l10n'
make[4]: Nothing to be done for 'all'.
make[4]: Leaving directory '/build/source/browser/l10n'
make[3]: Leaving directory '/build/source/browser'
make[2]: Leaving directory '/build/source/browser'
Making all in test
make[2]: Entering directory '/build/source/test'
  CXX      fakesockettest-fakesockettest.o
  CXX      ../net/fakesockettest-FakeSocket.o
  CXX      ../common/fakesockettest-DummyTraceEventEmitter.o
  CXX      ../common/fakesockettest-Log.o
  CXX      ../common/fakesockettest-Util.o
  CXX      ../common/fakesockettest-Util-server.o
  CXXLD    fakesockettest
  CXX      unittest-KitQueueTests.o
  CXX      unittest-RequestDetailsTests.o
  CXX      unittest-StringVectorTests.o
  CXX      unittest-FileServeWhiteBoxTests.o
  CXX      unittest-NetUtilWhiteBoxTests.o
  CXX      unittest-WhiteBoxTests.o
  CXX      unittest-HttpWhiteBoxTests.o
  CXX      unittest-DeltaTests.o
  CXX      unittest-UtilTests.o
  CXX      unittest-WopiProofTests.o
  CXX      unittest-UriTests.o
  CXX      ../kit/unittest-Kit.o
  CXX      ../kit/unittest-KitWebSocket.o
  CXX      ../kit/unittest-TestStubs.o
  CXX      ../wsd/unittest-FileServerUtil.o
  CXX      ../wsd/unittest-ProofKey.o
  CXX      ../wsd/unittest-RequestDetails.o
  CXX      ../wsd/unittest-TileCache.o
  CXX      ../common/unittest-Authorization.o
  CXX      ../common/unittest-ConfigUtil.o
  CXX      ../common/unittest-DummyTraceEventEmitter.o
  CXX      ../common/unittest-FileUtil.o
  CXX      ../common/unittest-Log.o
  CXX      ../common/unittest-Protocol.o
  CXX      ../common/unittest-Session.o
  CXX      ../common/unittest-SigUtil.o
  CXX      ../common/unittest-Simd.o
  CXX      ../common/unittest-SpookyV2.o
  CXX      ../common/unittest-StringVector.o
  CXX      ../common/unittest-TraceEvent.o
  CXX      ../common/unittest-Unit.o
  CXX      ../common/unittest-Uri.o
  CXX      ../common/unittest-Util-server.o
  CXX      ../common/unittest-Util.o
  CXX      ../kit/unittest-KitQueue.o
  CXX      ../kit/unittest-LogUI.o
  CXX      ../wsd/unittest-Exceptions.o
  CXX      ../net/unittest-HttpRequest.o
  CXX      ../net/unittest-Socket.o
  CXX      ../net/unittest-NetUtil.o
[01m[K../net/NetUtil.cpp:[m[K In member function '[01m[Kbool net::HostEntry::[01;32m[KisLocalhost[m[K() const[m[K':
[01m[K../net/NetUtil.cpp:295:65:[m[K [01;35m[Kwarning: [m[K'[01m[Kusing Poco::Net::NetworkInterface::NetworkInterfaceList = using Poco::Net::NetworkInterface::List = class std::vector&lt;Poco::Net::NetworkInterface&gt;[m[K' is deprecated:  [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  295 |         const Poco::Net::NetworkInterface::NetworkInterfaceList [01;35m[Klist[m[K =
      |                                                                 [01;35m[K^~~~[m[K
In file included from [01m[K../net/NetUtil.cpp:26[m[K:
[01m[K/nix/store/j00j4p6zh7pxzhsw44pvb98yqsil3w0s-poco-1.14.1-dev/include/Poco/Net/NetworkInterface.h:64:15:[m[K [01;36m[Knote: [m[Kdeclared here
   64 |         using [01;36m[KNetworkInterfaceList[m[K  POCO_DEPRECATED("") = List;
      |               [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
  CXX      ../wsd/unittest-Auth.o
  CXX      ../wsd/unittest-TestStubs.o
  CXX      unittest-test.o
  CXX      ../net/unittest-Ssl.o
  CXXLD    unittest
  CXX      ../common/unithttplib-Authorization.o
  CXX      ../common/unithttplib-ConfigUtil.o
  CXX      ../common/unithttplib-DummyTraceEventEmitter.o
  CXX      ../common/unithttplib-FileUtil.o
  CXX      ../common/unithttplib-Log.o
  CXX      ../common/unithttplib-Protocol.o
  CXX      ../common/unithttplib-Session.o
  CXX      ../common/unithttplib-SigUtil.o
  CXX      ../common/unithttplib-Simd.o
  CXX      ../common/unithttplib-SpookyV2.o
  CXX      ../common/unithttplib-StringVector.o
  CXX      ../common/unithttplib-TraceEvent.o
  CXX      ../common/unithttplib-Unit.o
  CXX      ../common/unithttplib-Uri.o
  CXX      ../common/unithttplib-Util-server.o
  CXX      ../common/unithttplib-Util.o
  CXX      ../kit/unithttplib-KitQueue.o
  CXX      ../kit/unithttplib-LogUI.o
  CXX      ../wsd/unithttplib-Exceptions.o
  CXX      ../net/unithttplib-HttpRequest.o
  CXX      ../net/unithttplib-Socket.o
  CXX      ../net/unithttplib-NetUtil.o
[01m[K../net/NetUtil.cpp:[m[K In member function '[01m[Kbool net::HostEntry::[01;32m[KisLocalhost[m[K() const[m[K':
[01m[K../net/NetUtil.cpp:295:65:[m[K [01;35m[Kwarning: [m[K'[01m[Kusing Poco::Net::NetworkInterface::NetworkInterfaceList = using Poco::Net::NetworkInterface::List = class std::vector&lt;Poco::Net::NetworkInterface&gt;[m[K' is deprecated:  [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  295 |         const Poco::Net::NetworkInterface::NetworkInterfaceList [01;35m[Klist[m[K =
      |                                                                 [01;35m[K^~~~[m[K
In file included from [01m[K../net/NetUtil.cpp:26[m[K:
[01m[K/nix/store/j00j4p6zh7pxzhsw44pvb98yqsil3w0s-poco-1.14.1-dev/include/Poco/Net/NetworkInterface.h:64:15:[m[K [01;36m[Knote: [m[Kdeclared here
   64 |         using [01;36m[KNetworkInterfaceList[m[K  POCO_DEPRECATED("") = List;
      |               [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
  CXX      ../wsd/unithttplib-Auth.o
  CXX      unithttplib-test.o
  CXX      unithttplib-HttpRequestTests.o
  CXX      ../net/unithttplib-Ssl.o
  CXXLD    unithttplib

Running build-time unit tests.  For more thorough testing, please run 'make check'.
Test output is in /build/source/test/test.log and is displayed on failure.

Fontconfig error: Cannot load default config file: No such file: (null)

=============== START KitQueueTests::testTileCombinedRendering
tst-12961-12961 2025-03-27 18:56:06.354064 +0000 [ unittest ] ERR  No existing session for any tiles in queue.| kit/KitQueue.cpp:430
tst-12961-12961 2025-03-27 18:56:06.354095 +0000 [ unittest ] ERR  No existing session for any tiles in queue.| kit/KitQueue.cpp:430
tst-12961-12961 2025-03-27 18:56:06.354102 +0000 [ unittest ] ERR  No existing session for any tiles in queue.| kit/KitQueue.cpp:430

=============== END KitQueueTests::testTileCombinedRendering (0ms) ===============

=============== START KitQueueTests::testTileRecombining
tst-12961-12961 2025-03-27 18:56:06.354116 +0000 [ unittest ] ERR  No existing session for any tiles in queue.| kit/KitQueue.cpp:430
tst-12961-12961 2025-03-27 18:56:06.354123 +0000 [ unittest ] ERR  No existing session for any tiles in queue.| kit/KitQueue.cpp:430
tst-12961-12961 2025-03-27 18:56:06.354127 +0000 [ unittest ] ERR  No existing session for any tiles in queue.| kit/KitQueue.cpp:430

=============== END KitQueueTests::testTileRecombining (0ms) ===============

=============== START KitQueueTests::testSenderQueue

=============== END KitQueueTests::testSenderQueue (0ms) ===============

=============== START KitQueueTests::testSenderQueueProgress

=============== END KitQueueTests::testSenderQueueProgress (0ms) ===============

=============== START KitQueueTests::testSenderQueueTileDeduplication

=============== END KitQueueTests::testSenderQueueTileDeduplication (0ms) ===============

=============== START KitQueueTests::testInvalidateViewCursorDeduplication

=============== END KitQueueTests::testInvalidateViewCursorDeduplication (0ms) ===============

=============== START KitQueueTests::testCallbackModifiedStatusIsSkipped

=============== END KitQueueTests::testCallbackModifiedStatusIsSkipped (0ms) ===============

=============== START KitQueueTests::testCallbackInvalidation

=============== END KitQueueTests::testCallbackInvalidation (0ms) ===============

=============== START KitQueueTests::testCallbackIndicatorValue

=============== END KitQueueTests::testCallbackIndicatorValue (0ms) ===============

=============== START KitQueueTests::testCallbackPageSize

=============== END KitQueueTests::testCallbackPageSize (0ms) ===============

=============== START RequestDetailsTests::testDownloadURI

=============== END RequestDetailsTests::testDownloadURI (0ms) ===============

=============== START RequestDetailsTests::testCoolURI

=============== END RequestDetailsTests::testCoolURI (0ms) ===============

=============== START RequestDetailsTests::testLocal

=============== END RequestDetailsTests::testLocal (0ms) ===============

=============== START RequestDetailsTests::testLocalHexified

=============== END RequestDetailsTests::testLocalHexified (0ms) ===============

=============== START RequestDetailsTests::testRequestDetails

=============== END RequestDetailsTests::testRequestDetails (0ms) ===============

=============== START RequestDetailsTests::testAuthorization
tst-12961-12961 2025-03-27 18:56:06.354655 +0000 [ unittest ] ERR  No HTTP Authorization type detected. Assuming no authorization needed. Specify access_token to set the Authorization Bearer header.| common/Authorization.cpp:86
tst-12961-12961 2025-03-27 18:56:06.354669 +0000 [ unittest ] ERR  No HTTP Authorization type detected. Assuming no authorization needed. Specify access_token to set the Authorization Bearer header.| common/Authorization.cpp:86

=============== END RequestDetailsTests::testAuthorization (0ms) ===============

=============== START StringVectorTests::testTokenizer

=============== END StringVectorTests::testTokenizer (0ms) ===============

=============== START StringVectorTests::testTokenizerTokenizeAnyOf

=============== END StringVectorTests::testTokenizerTokenizeAnyOf (0ms) ===============

=============== START StringVectorTests::testStringVector

=============== END StringVectorTests::testStringVector (0ms) ===============

=============== START FileServeTests::testUIDefaults
tst-12961-12961 2025-03-27 18:56:06.354710 +0000 [ unittest ] ERR  unknown UI default's component huh| wsd/FileServerUtil.cpp:301
tst-12961-12961 2025-03-27 18:56:06.354729 +0000 [ unittest ] ERR  unknown UI default's component bah| wsd/FileServerUtil.cpp:301
tst-12961-12961 2025-03-27 18:56:06.354738 +0000 [ unittest ] ERR  unknown UI default's component bah| wsd/FileServerUtil.cpp:301

=============== END FileServeTests::testUIDefaults (0ms) ===============

=============== START FileServeTests::testCSSVars
tst-12961-12961 2025-03-27 18:56:06.354754 +0000 [ unittest ] ERR  Skipping the token [--co-sometext#324] since it does not have '='| wsd/FileServerUtil.cpp:410
tst-12961-12961 2025-03-27 18:56:06.354756 +0000 [ unittest ] ERR  Skipping the token [--some-val=3453--some-other-val=4536] since it has more than one '=' pair| wsd/FileServerUtil.cpp:419

=============== END FileServeTests::testCSSVars (0ms) ===============

=============== START FileServeTests::testPreProcessedFile

=============== END FileServeTests::testPreProcessedFile (0ms) ===============

=============== START FileServeTests::testPreProcessedFileRoundtrip

=============== END FileServeTests::testPreProcessedFileRoundtrip (0ms) ===============

=============== START FileServeTests::testPreProcessedFileSubstitution

&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; FAILED FileServeTests::testPreProcessedFileSubstitution &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;

Exception: equality assertion failed
- Expected:
&lt;!DOCTYPE html&gt;
&lt;html %UI_RTL_SETTINGS%&gt;&lt;head&gt;&lt;meta http-equiv="Content-Type" content="text/html; charset=UTF-8"&gt;
&lt;title&gt;Online Editor&lt;/title&gt;
&lt;meta charset="utf-8"&gt;
&lt;meta name="viewport" content="width=device-width, initial-scale=1.0 minimum-scale=1.0, maximum-scale=1.0, user-scalable=no"&gt;
&lt;meta name="previewImg" content="data:image/svg+xml;base64,PHN2ZyB4bWxucz0naHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmcnIHZpZXdCb3g9JzAgMCAyMDAgMjAwJz4KICAgPGNpcmNsZSB0cmFuc2Zvcm09J3JvdGF0ZSgwKScgdHJhbnNmb3JtLW9yaWdpbj0nY2VudGVyJyBmaWxsPSdub25lJyBzdHJva2U9JyNCNkI2QjYnIHN0cm9rZS13aWR0aD0nMTUnIHN0cm9rZS1saW5lY2FwPSdyb3VuZCcgc3Ryb2tlLWRhc2hhcnJheT0nMjMwIDEwMDAnIHN0cm9rZS1kYXNob2Zmc2V0PScwJyBjeD0nMTAwJyBjeT0nMTAwJyByPSc3MCc+CiAgICAgPGFuaW1hdGVUcmFuc2Zvcm0KICAgICAgICAgYXR0cmlidXRlTmFtZT0ndHJhbnNmb3JtJwogICAgICAgICB0eXBlPSdyb3RhdGUnCiAgICAgICAgIGZyb209JzAnCiAgICAgICAgIHRvPSczNjAnCiAgICAgICAgIGR1cj0nMicKICAgICAgICAgcmVwZWF0Q291bnQ9J2luZGVmaW5pdGUnPgogICAgICA8L2FuaW1hdGVUcmFuc2Zvcm0+CiAgIDwvY2lyY2xlPgo8L3N2Zz4="&gt;
&lt;meta name="previewSmile" content="data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIGhlaWdodD0iMjRweCIgdmlld0JveD0iMCAtOTYwIDk2MCA5NjAiIHdpZHRoPSIyNHB4IiBmaWxsPSIjNWY2MzY4Ij48cGF0aCBkPSJtNDI0LTI5NiAyODItMjgyLTU2LTU2LTIyNiAyMjYtMTE0LTExNC01NiA1NiAxNzAgMTcwWm01NiAyMTZxLTgzIDAtMTU2LTMxLjVUMTk3LTE5N3EtNTQtNTQtODUuNS0xMjdUODAtNDgwcTAtODMgMzEuNS0xNTZUMTk3LTc2M3E1NC01NCAxMjctODUuNVQ0ODAtODgwcTgzIDAgMTU2IDMxLjVUNzYzLTc2M3E1NCA1NCA4NS41IDEyN1Q4ODAtNDgwcTAgODMtMzEuNSAxNTZUNzYzLTE5N3EtNTQgNTQtMTI3IDg1LjVUNDgwLTgwWm0wLTgwcTEzNCAwIDIyNy05M3Q5My0yMjdxMC0xMzQtOTMtMjI3dC0yMjctOTNxLTEzNCAwLTIyNyA5M3QtOTMgMjI3cTAgMTM0IDkzIDIyN3QyMjcgOTNabTAtMzIwWiIvPjwvc3ZnPg=="&gt;

  &lt;input type="hidden" id="init-welcome-url" value="%WELCOME_URL%" /&gt;
  &lt;input type="hidden" id="init-feedback-url" value="%FEEDBACK_URL%" /&gt;
  &lt;input type="hidden" id="init-buy-product-url" value="" /&gt;
  &lt;input type="hidden" id="init-app-type" value="browser" /&gt;
  &lt;input type="hidden" id="init-css-vars" value="" /&gt;

&lt;input type="hidden" id="init-product-branding-name" value="%PRODUCT_BRANDING_NAME%" /&gt;
&lt;input type="hidden" id="init-product-branding-url" value="%PRODUCT_BRANDING_URL%" /&gt;

&lt;input type="hidden" id="init-uri-prefix" value="%SERVICE_ROOT%/browser/%VERSION%/" /&gt;
&lt;input type="hidden" id="init-branding-name" value="" /&gt;

&lt;link rel="stylesheet" href="%SERVICE_ROOT%/browser/%VERSION%/bundle.css" /&gt;

&lt;!--%BRANDING_CSS%--&gt; &lt;!-- add your logo here --&gt;

&lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/uno-localizations-override.json" type="application/vnd.oftn.l10n+json"/&gt;
   &lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/localizations.json" type="application/vnd.oftn.l10n+json"/&gt;
   &lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/locore-localizations.json" type="application/vnd.oftn.l10n+json"/&gt;
   &lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/help-localizations.json" type="application/vnd.oftn.l10n+json"/&gt;
   &lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/uno-localizations.json" type="application/vnd.oftn.l10n+json"/&gt;
&lt;/head&gt;

  &lt;body&gt;
    &lt;!--The "controls" div holds map controls such as the Zoom button and
        it's separated from the map in order to have the controls on the top
        of the page all the time.

        The "document-container" div is the actual display of the document, is
        what the user sees and it should be no larger than the screen size.

        The "map" div is the actual document and it has the document's size
        and width, this being inside the smaller "document-container" will
        cause the content to overflow, creating scrollbars --&gt;

    &lt;dialog id="content-keeper"&gt;
      &lt;nav class="main-nav" role="navigation"&gt;
        &lt;!-- Mobile menu toggle button (hamburger/x icon) --&gt;
        &lt;input id="main-menu-state" type="checkbox" /&gt;
        &lt;ul id="main-menu" class="sm sm-simple lo-menu readonly"&gt;&lt;/ul&gt;
        &lt;div id="document-titlebar"&gt;
          &lt;div class="document-title"&gt;
            &lt;!-- visuallyhidden: hide it visually but keep it available to screen reader and other assistive technology --&gt;
            &lt;label class="visuallyhidden" for="document-name-input" aria-hidden="false"&gt;Document name&lt;/label&gt;
            &lt;input id="document-name-input" type="text" spellcheck="false" disabled="true" /&gt;
            &lt;div id="document-name-input-loading-bar"&gt;&lt;/div&gt;
            &lt;progress id="document-name-input-progress-bar" class="progress-bar" value="0" max="99"&gt;&lt;/progress&gt;
          &lt;/div&gt;
        &lt;/div&gt;

        &lt;div id="userListHeader"&gt;
          &lt;div id="followingChipBackground"&gt;
            &lt;div id="followingChip"&gt;&lt;/div&gt;
          &lt;/div&gt;
          &lt;div id="userListSummaryBackground"&gt;&lt;button id="userListSummary"&gt;&lt;/button&gt;&lt;/div&gt;
        &lt;/div&gt;
        &lt;div id="closebuttonwrapperseparator"&gt;&lt;/div&gt;
        &lt;div id="closebuttonwrapper"&gt;
          &lt;button class="closebuttonimage" id="closebutton" accesskey="ZC"&gt;&lt;/button&gt;
        &lt;/div&gt;
      &lt;/nav&gt;

      &lt;div id="toolbar-wrapper" role="toolbar" aria-orientation="horizontal"&gt;
          &lt;div id="toolbar-row" class="toolbar-row"&gt;
            &lt;div id="toolbar-logo"&gt;&lt;/div&gt;
            &lt;div id="toolbar-mobile-back" class="editmode-off"&gt;&lt;/div&gt;
            &lt;div class="jsdialog ui-spacer"&gt;&lt;/div&gt;
            &lt;div id="toolbar-up"&gt;&lt;/div&gt;
            &lt;div id="toolbar-hamburger"&gt;
              &lt;label class="main-menu-btn" for="main-menu-state"&gt;
                &lt;span class="main-menu-btn-icon" id="main-menu-btn-icon"&gt;&lt;/span&gt;
              &lt;/label&gt;
            &lt;/div&gt;
          &lt;/div&gt;
        &lt;div id="formulabar-row" class="hidden"&gt;
          &lt;div id="addressInput"&gt;&lt;/div&gt;
          &lt;div id="formulabar"&gt;&lt;/div&gt;
        &lt;/div&gt;
        &lt;progress id="mobile-progress-bar" class="progress-bar" value="0" max="99"&gt;&lt;/progress&gt;
      &lt;/div&gt;

      &lt;input id="insertgraphic" aria-labelledby="menu-insertgraphic" type="file" accept="image/*"&gt;
      &lt;input id="insertmultimedia" aria-labelledby="menu-insertmultimedia" type="file" accept="audio/*, video/*"&gt;
      &lt;input id="selectbackground" aria-labelledby="menu-selectbackground" type="file" accept="image/*"&gt;
    &lt;/dialog&gt;

    &lt;div id="main-document-content"&gt;
      &lt;div id="presentation-controls-wrapper" class="readonly"&gt;
        &lt;div id="slide-sorter"&gt;&lt;/div&gt;
        &lt;div id="presentation-toolbar"&gt;&lt;/div&gt;
      &lt;/div&gt;
      &lt;div id="document-container" class="readonly" dir="ltr"&gt;
        &lt;div id="map"&gt;&lt;/div&gt;
      &lt;/div&gt;
      &lt;div id="sidebar-dock-wrapper"&gt;
        &lt;div id="sidebar-panel"&gt;&lt;/div&gt;
      &lt;/div&gt;
    &lt;/div&gt;

    &lt;div id="spreadsheet-toolbar" class="hidden"&gt;&lt;/div&gt;

    &lt;div id="mobile-edit-button"&gt;
      &lt;div id="mobile-edit-button-image"&gt;&lt;/div&gt;
    &lt;/div&gt;

    &lt;div id="toolbar-down"&gt;&lt;/div&gt;
    &lt;div id="toolbar-search"&gt;&lt;/div&gt;
    &lt;div id="mobile-wizard"&gt;
      &lt;div id="mobile-wizard-tabs"&gt;&lt;/div&gt;
      &lt;table id="mobile-wizard-titlebar" class="mobile-wizard-titlebar" width="100%"&gt;
        &lt;tr&gt;
          &lt;td id="mobile-wizard-back" class="mobile-wizard-back"&gt;&lt;/td&gt;
          &lt;td id="mobile-wizard-title" class="mobile-wizard-title ui-widget"&gt;&lt;/td&gt;
        &lt;/tr&gt;
      &lt;/table&gt;
      &lt;div id="mobile-wizard-content"&gt;&lt;/div&gt;
    &lt;/div&gt;

    &lt;!-- Remove if you don't want the About dialog --&gt;
    &lt;dialog&gt;
      &lt;div id="about-dialog" tabIndex="0"&gt;
        &lt;div id="about-dialog-header"&gt;
          &lt;fig id="integrator-logo"&gt;&lt;/fig&gt;
          &lt;h1 id="product-name"&gt;Collabora Online&lt;/h1&gt;
        &lt;/div&gt;
        &lt;hr/&gt;
        &lt;div id="about-dialog-container"&gt;
          &lt;div id="about-dialog-logos"&gt;
            &lt;fig id="product-logo"&gt;&lt;/fig&gt;
            &lt;fig id="lokit-logo"&gt;&lt;/fig&gt;
          &lt;/div&gt;
          &lt;div id="about-dialog-info-container"&gt;
            &lt;div id="about-dialog-info"&gt;
              &lt;div id="coolwsd-version-label"&gt;&lt;/div&gt;
              &lt;div class="about-dialog-info-div"&gt;&lt;div id="coolwsd-version" dir="ltr"&gt;&lt;/div&gt;&lt;/div&gt;
              &lt;div class="spacer"&gt;&lt;/div&gt;
              &lt;div id="lokit-version-label"&gt;&lt;/div&gt;
              &lt;div class="about-dialog-info-div"&gt;&lt;div id="lokit-version" dir="ltr"&gt;&lt;/div&gt;&lt;/div&gt;
              &lt;div id="served-by"&gt;&lt;span id="served-by-label"&gt;&lt;/span&gt;&nbsp;&lt;span id="os-info"&gt;&lt;/span&gt;&nbsp;&lt;wbr&gt;&lt;span id="coolwsd-id"&gt;&lt;/span&gt;&lt;/div&gt;
              &lt;div id="slow-proxy"&gt;&lt;/div&gt;

              &lt;div id="routeToken"&gt;&lt;/div&gt;
              &lt;div id="timeZone"&gt;&lt;/div&gt;
              &lt;div id="wopi-host-id"&gt;%WOPI_HOST_ID%&lt;/div&gt;
              &lt;p class="about-dialog-info-div"&gt;&lt;span dir="ltr"&gt;Copyright © 2025, nixbld.&lt;/span&gt;&lt;/p&gt;
            &lt;/div&gt;
          &lt;/div&gt;
        &lt;/div&gt;
      &lt;/div&gt;
    &lt;/dialog&gt;

      &lt;input type="hidden" id="initial-variables"
      data-host = "%HOST%"
      data-service-root = "%SERVICE_ROOT%"
      data-hexify-url = "%HEXIFY_URL%"
      data-version-path = "%VERSION%"
      data-access-token = ""
      data-access-token-ttl = ""
      data-access-header = ""
      data-post-message-origin-ext = ""
      data-cool-logging = "%BROWSER_LOGGING%"
      data-coolwsd-version = "%COOLWSD_VERSION%"
      data-enable-welcome-message = "%ENABLE_WELCOME_MSG%"
      data-auto-show-welcome = "%AUTO_SHOW_WELCOME%"
      data-auto-show-feedback = "%AUTO_SHOW_FEEDBACK%"
      data-allow-update-notification = "%ENABLE_UPDATE_NOTIFICATION%"
      data-user-interface-mode = "%USER_INTERFACE_MODE%"
      data-use-integration-theme = "%USE_INTEGRATION_THEME%"
      data-statusbar-save-indicator = "%STATUSBAR_SAVE_INDICATOR%"
      data-enable-macros-execution = "%ENABLE_MACROS_EXECUTION%"
      data-enable-accessibility = "%ENABLE_ACCESSIBILITY%"
      data-out-of-focus-timeout-secs = "%OUT_OF_FOCUS_TIMEOUT_SECS%"
      data-idle-timeout-secs = "%IDLE_TIMEOUT_SECS%"
      data-min-saved-message-timeout-secs = "%MIN_SAVED_MESSAGE_TIMEOUT_SECS%";
      data-protocol-debug = "%PROTOCOL_DEBUG%"
      data-enable-debug = "%ENABLE_DEBUG%"
      data-frame-ancestors = "%FRAME_ANCESTORS%"
      data-socket-proxy = "%SOCKET_PROXY%"
      data-ui-defaults = ""
      data-check-file-info-override = ""
      data-deepl-enabled = "%DEEPL_ENABLED%"
      data-zotero-enabled = "%ZOTERO_ENABLED%"
      data-document-signing-enabled = "%DOCUMENT_SIGNING_ENABLED%"
      data-saved-ui-state = "%SAVED_UI_STATE%"
      data-extra-export-formats = "%EXTRA_EXPORT_FORMATS%"
      data-wasm-enabled = "%WASM_ENABLED%"
      data-indirection-url = "%INDIRECTION_URL%"
      data-geolocation-setup = "%GEOLOCATION_SETUP%"
      data-canvas-slideshow-enabled = "%CANVAS_SLIDESHOW_ENABLED%"
      /&gt;

&lt;script type="text/javascript" src="%SERVICE_ROOT%/browser/%VERSION%/global.js"&gt;&lt;/script&gt;

&lt;script src="%SERVICE_ROOT%/browser/%VERSION%/bundle.js" defer&gt;&lt;/script&gt;

 &lt;!-- logo onclick handler --&gt;
&lt;/body&gt;&lt;/html&gt;

- Actual  :
&lt;!DOCTYPE html&gt;
&lt;html %UI_RTL_SETTINGS%&gt;&lt;head&gt;&lt;meta http-equiv="Content-Type" content="text/html; charset=UTF-8"&gt;
&lt;title&gt;Online Editor&lt;/title&gt;
&lt;meta charset="utf-8"&gt;
&lt;meta name="viewport" content="width=device-width, initial-scale=1.0 minimum-scale=1.0, maximum-scale=1.0, user-scalable=no"&gt;
&lt;meta name="previewImg" content="data:image/svg+xml;base64,PHN2ZyB4bWxucz0naHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmcnIHZpZXdCb3g9JzAgMCAyMDAgMjAwJz4KICAgPGNpcmNsZSB0cmFuc2Zvcm09J3JvdGF0ZSgwKScgdHJhbnNmb3JtLW9yaWdpbj0nY2VudGVyJyBmaWxsPSdub25lJyBzdHJva2U9JyNCNkI2QjYnIHN0cm9rZS13aWR0aD0nMTUnIHN0cm9rZS1saW5lY2FwPSdyb3VuZCcgc3Ryb2tlLWRhc2hhcnJheT0nMjMwIDEwMDAnIHN0cm9rZS1kYXNob2Zmc2V0PScwJyBjeD0nMTAwJyBjeT0nMTAwJyByPSc3MCc+CiAgICAgPGFuaW1hdGVUcmFuc2Zvcm0KICAgICAgICAgYXR0cmlidXRlTmFtZT0ndHJhbnNmb3JtJwogICAgICAgICB0eXBlPSdyb3RhdGUnCiAgICAgICAgIGZyb209JzAnCiAgICAgICAgIHRvPSczNjAnCiAgICAgICAgIGR1cj0nMicKICAgICAgICAgcmVwZWF0Q291bnQ9J2luZGVmaW5pdGUnPgogICAgICA8L2FuaW1hdGVUcmFuc2Zvcm0+CiAgIDwvY2lyY2xlPgo8L3N2Zz4="&gt;
&lt;meta name="previewSmile" content="data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIGhlaWdodD0iMjRweCIgdmlld0JveD0iMCAtOTYwIDk2MCA5NjAiIHdpZHRoPSIyNHB4IiBmaWxsPSIjNWY2MzY4Ij48cGF0aCBkPSJtNDI0LTI5NiAyODItMjgyLTU2LTU2LTIyNiAyMjYtMTE0LTExNC01NiA1NiAxNzAgMTcwWm01NiAyMTZxLTgzIDAtMTU2LTMxLjVUMTk3LTE5N3EtNTQtNTQtODUuNS0xMjdUODAtNDgwcTAtODMgMzEuNS0xNTZUMTk3LTc2M3E1NC01NCAxMjctODUuNVQ0ODAtODgwcTgzIDAgMTU2IDMxLjVUNzYzLTc2M3E1NCA1NCA4NS41IDEyN1Q4ODAtNDgwcTAgODMtMzEuNSAxNTZUNzYzLTE5N3EtNTQgNTQtMTI3IDg1LjVUNDgwLTgwWm0wLTgwcTEzNCAwIDIyNy05M3Q5My0yMjdxMC0xMzQtOTMtMjI3dC0yMjctOTNxLTEzNCAwLTIyNyA5M3QtOTMgMjI3cTAgMTM0IDkzIDIyN3QyMjcgOTNabTAtMzIwWiIvPjwvc3ZnPg=="&gt;

  &lt;input type="hidden" id="init-welcome-url" value="%WELCOME_URL%" /&gt;
  &lt;input type="hidden" id="init-feedback-url" value="%FEEDBACK_URL%" /&gt;
  &lt;input type="hidden" id="init-buy-product-url" value="%BUYPRODUCT_URL%" /&gt;
  &lt;input type="hidden" id="init-app-type" value="browser" /&gt;
  &lt;input type="hidden" id="init-css-vars" value="&lt;!--%CSS_VARIABLES%--&gt;" /&gt;

&lt;input type="hidden" id="init-product-branding-name" value="%PRODUCT_BRANDING_NAME%" /&gt;
&lt;input type="hidden" id="init-product-branding-url" value="%PRODUCT_BRANDING_URL%" /&gt;

&lt;input type="hidden" id="init-uri-prefix" value="%SERVICE_ROOT%/browser/%VERSION%/" /&gt;
&lt;input type="hidden" id="init-branding-name" value="%BRANDING_THEME%" /&gt;

&lt;link rel="stylesheet" href="%SERVICE_ROOT%/browser/%VERSION%/bundle.css" /&gt;

&lt;!--%BRANDING_CSS%--&gt; &lt;!-- add your logo here --&gt;

&lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/uno-localizations-override.json" type="application/vnd.oftn.l10n+json"/&gt;
   &lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/localizations.json" type="application/vnd.oftn.l10n+json"/&gt;
   &lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/locore-localizations.json" type="application/vnd.oftn.l10n+json"/&gt;
   &lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/help-localizations.json" type="application/vnd.oftn.l10n+json"/&gt;
   &lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/uno-localizations.json" type="application/vnd.oftn.l10n+json"/&gt;
&lt;/head&gt;

  &lt;body&gt;
    &lt;!--The "controls" div holds map controls such as the Zoom button and
        it's separated from the map in order to have the controls on the top
        of the page all the time.

        The "document-container" div is the actual display of the document, is
        what the user sees and it should be no larger than the screen size.

        The "map" div is the actual document and it has the document's size
        and width, this being inside the smaller "document-container" will
        cause the content to overflow, creating scrollbars --&gt;

    &lt;dialog id="content-keeper"&gt;
      &lt;nav class="main-nav" role="navigation"&gt;
        &lt;!-- Mobile menu toggle button (hamburger/x icon) --&gt;
        &lt;input id="main-menu-state" type="checkbox" /&gt;
        &lt;ul id="main-menu" class="sm sm-simple lo-menu readonly"&gt;&lt;/ul&gt;
        &lt;div id="document-titlebar"&gt;
          &lt;div class="document-title"&gt;
            &lt;!-- visuallyhidden: hide it visually but keep it available to screen reader and other assistive technology --&gt;
            &lt;label class="visuallyhidden" for="document-name-input" aria-hidden="false"&gt;Document name&lt;/label&gt;
            &lt;input id="document-name-input" type="text" spellcheck="false" disabled="true" /&gt;
            &lt;div id="document-name-input-loading-bar"&gt;&lt;/div&gt;
            &lt;progress id="document-name-input-progress-bar" class="progress-bar" value="0" max="99"&gt;&lt;/progress&gt;
          &lt;/div&gt;
        &lt;/div&gt;

        &lt;div id="userListHeader"&gt;
          &lt;div id="followingChipBackground"&gt;
            &lt;div id="followingChip"&gt;&lt;/div&gt;
          &lt;/div&gt;
          &lt;div id="userListSummaryBackground"&gt;&lt;button id="userListSummary"&gt;&lt;/button&gt;&lt;/div&gt;
        &lt;/div&gt;
        &lt;div id="closebuttonwrapperseparator"&gt;&lt;/div&gt;
        &lt;div id="closebuttonwrapper"&gt;
          &lt;button class="closebuttonimage" id="closebutton" accesskey="ZC"&gt;&lt;/button&gt;
        &lt;/div&gt;
      &lt;/nav&gt;

      &lt;div id="toolbar-wrapper" role="toolbar" aria-orientation="horizontal"&gt;
          &lt;div id="toolbar-row" class="toolbar-row"&gt;
            &lt;div id="toolbar-logo"&gt;&lt;/div&gt;
            &lt;div id="toolbar-mobile-back" class="editmode-off"&gt;&lt;/div&gt;
            &lt;div class="jsdialog ui-spacer"&gt;&lt;/div&gt;
            &lt;div id="toolbar-up"&gt;&lt;/div&gt;
            &lt;div id="toolbar-hamburger"&gt;
              &lt;label class="main-menu-btn" for="main-menu-state"&gt;
                &lt;span class="main-menu-btn-icon" id="main-menu-btn-icon"&gt;&lt;/span&gt;
              &lt;/label&gt;
            &lt;/div&gt;
          &lt;/div&gt;
        &lt;div id="formulabar-row" class="hidden"&gt;
          &lt;div id="addressInput"&gt;&lt;/div&gt;
          &lt;div id="formulabar"&gt;&lt;/div&gt;
        &lt;/div&gt;
        &lt;progress id="mobile-progress-bar" class="progress-bar" value="0" max="99"&gt;&lt;/progress&gt;
      &lt;/div&gt;

      &lt;input id="insertgraphic" aria-labelledby="menu-insertgraphic" type="file" accept="image/*"&gt;
      &lt;input id="insertmultimedia" aria-labelledby="menu-insertmultimedia" type="file" accept="audio/*, video/*"&gt;
      &lt;input id="selectbackground" aria-labelledby="menu-selectbackground" type="file" accept="image/*"&gt;
    &lt;/dialog&gt;

    &lt;div id="main-document-content"&gt;
      &lt;div id="presentation-controls-wrapper" class="readonly"&gt;
        &lt;div id="slide-sorter"&gt;&lt;/div&gt;
        &lt;div id="presentation-toolbar"&gt;&lt;/div&gt;
      &lt;/div&gt;
      &lt;div id="document-container" class="readonly" dir="ltr"&gt;
        &lt;div id="map"&gt;&lt;/div&gt;
      &lt;/div&gt;
      &lt;div id="sidebar-dock-wrapper"&gt;
        &lt;div id="sidebar-panel"&gt;&lt;/div&gt;
      &lt;/div&gt;
    &lt;/div&gt;

    &lt;div id="spreadsheet-toolbar" class="hidden"&gt;&lt;/div&gt;

    &lt;div id="mobile-edit-button"&gt;
      &lt;div id="mobile-edit-button-image"&gt;&lt;/div&gt;
    &lt;/div&gt;

    &lt;div id="toolbar-down"&gt;&lt;/div&gt;
    &lt;div id="toolbar-search"&gt;&lt;/div&gt;
    &lt;div id="mobile-wizard"&gt;
      &lt;div id="mobile-wizard-tabs"&gt;&lt;/div&gt;
      &lt;table id="mobile-wizard-titlebar" class="mobile-wizard-titlebar" width="100%"&gt;
        &lt;tr&gt;
          &lt;td id="mobile-wizard-back" class="mobile-wizard-back"&gt;&lt;/td&gt;
          &lt;td id="mobile-wizard-title" class="mobile-wizard-title ui-widget"&gt;&lt;/td&gt;
        &lt;/tr&gt;
      &lt;/table&gt;
      &lt;div id="mobile-wizard-content"&gt;&lt;/div&gt;
    &lt;/div&gt;

    &lt;!-- Remove if you don't want the About dialog --&gt;
    &lt;dialog&gt;
      &lt;div id="about-dialog" tabIndex="0"&gt;
        &lt;div id="about-dialog-header"&gt;
          &lt;fig id="integrator-logo"&gt;&lt;/fig&gt;
          &lt;h1 id="product-name"&gt;Collabora Online&lt;/h1&gt;
        &lt;/div&gt;
        &lt;hr/&gt;
        &lt;div id="about-dialog-container"&gt;
          &lt;div id="about-dialog-logos"&gt;
            &lt;fig id="product-logo"&gt;&lt;/fig&gt;
            &lt;fig id="lokit-logo"&gt;&lt;/fig&gt;
          &lt;/div&gt;
          &lt;div id="about-dialog-info-container"&gt;
            &lt;div id="about-dialog-info"&gt;
              &lt;div id="coolwsd-version-label"&gt;&lt;/div&gt;
              &lt;div class="about-dialog-info-div"&gt;&lt;div id="coolwsd-version" dir="ltr"&gt;&lt;/div&gt;&lt;/div&gt;
              &lt;div class="spacer"&gt;&lt;/div&gt;
              &lt;div id="lokit-version-label"&gt;&lt;/div&gt;
              &lt;div class="about-dialog-info-div"&gt;&lt;div id="lokit-version" dir="ltr"&gt;&lt;/div&gt;&lt;/div&gt;
              &lt;div id="served-by"&gt;&lt;span id="served-by-label"&gt;&lt;/span&gt;&nbsp;&lt;span id="os-info"&gt;&lt;/span&gt;&nbsp;&lt;wbr&gt;&lt;span id="coolwsd-id"&gt;&lt;/span&gt;&lt;/div&gt;
              &lt;div id="slow-proxy"&gt;&lt;/div&gt;

              &lt;div id="routeToken"&gt;&lt;/div&gt;
              &lt;div id="timeZone"&gt;&lt;/div&gt;
              &lt;div id="wopi-host-id"&gt;%WOPI_HOST_ID%&lt;/div&gt;
              &lt;p class="about-dialog-info-div"&gt;&lt;span dir="ltr"&gt;Copyright © 2025, nixbld.&lt;/span&gt;&lt;/p&gt;
            &lt;/div&gt;
          &lt;/div&gt;
        &lt;/div&gt;
      &lt;/div&gt;
    &lt;/dialog&gt;

      &lt;input type="hidden" id="initial-variables"
      data-host = "%HOST%"
      data-service-root = "%SERVICE_ROOT%"
      data-hexify-url = "%HEXIFY_URL%"
      data-version-path = "%VERSION%"
      data-access-token = "%ACCESS_TOKEN%"
      data-access-token-ttl = "%ACCESS_TOKEN_TTL%"
      data-access-header = "%ACCESS_HEADER%"
      data-post-message-origin-ext = "%POSTMESSAGE_ORIGIN%"
      data-cool-logging = "%BROWSER_LOGGING%"
      data-coolwsd-version = "%COOLWSD_VERSION%"
      data-enable-welcome-message = "%ENABLE_WELCOME_MSG%"
      data-auto-show-welcome = "%AUTO_SHOW_WELCOME%"
      data-auto-show-feedback = "%AUTO_SHOW_FEEDBACK%"
      data-allow-update-notification = "%ENABLE_UPDATE_NOTIFICATION%"
      data-user-interface-mode = "%USER_INTERFACE_MODE%"
      data-use-integration-theme = "%USE_INTEGRATION_THEME%"
      data-statusbar-save-indicator = "%STATUSBAR_SAVE_INDICATOR%"
      data-enable-macros-execution = "%ENABLE_MACROS_EXECUTION%"
      data-enable-accessibility = "%ENABLE_ACCESSIBILITY%"
      data-out-of-focus-timeout-secs = "%OUT_OF_FOCUS_TIMEOUT_SECS%"
      data-idle-timeout-secs = "%IDLE_TIMEOUT_SECS%"
      data-min-saved-message-timeout-secs = "%MIN_SAVED_MESSAGE_TIMEOUT_SECS%";
      data-protocol-debug = "%PROTOCOL_DEBUG%"
      data-enable-debug = "%ENABLE_DEBUG%"
      data-frame-ancestors = "%FRAME_ANCESTORS%"
      data-socket-proxy = "%SOCKET_PROXY%"
      data-ui-defaults = "%UI_DEFAULTS%"
      data-check-file-info-override = "%CHECK_FILE_INFO_OVERRIDE%"
      data-deepl-enabled = "%DEEPL_ENABLED%"
      data-zotero-enabled = "%ZOTERO_ENABLED%"
      data-document-signing-enabled = "%DOCUMENT_SIGNING_ENABLED%"
      data-saved-ui-state = "%SAVED_UI_STATE%"
      data-extra-export-formats = "%EXTRA_EXPORT_FORMATS%"
      data-wasm-enabled = "%WASM_ENABLED%"
      data-indirection-url = "%INDIRECTION_URL%"
      data-geolocation-setup = "%GEOLOCATION_SETUP%"
      data-canvas-slideshow-enabled = "%CANVAS_SLIDESHOW_ENABLED%"
      /&gt;

&lt;script type="text/javascript" src="%SERVICE_ROOT%/browser/%VERSION%/global.js"&gt;&lt;/script&gt;

&lt;script src="%SERVICE_ROOT%/browser/%VERSION%/bundle.js" defer&gt;&lt;/script&gt;

&lt;!--%BRANDING_JS%--&gt; &lt;!-- logo onclick handler --&gt;
&lt;/body&gt;&lt;/html&gt;

- orig != recon
	at FileServeWhiteBoxTests.cpp:413

=============== END FileServeTests::testPreProcessedFileSubstitution (1ms) ===============

=============== START NetUtilWhiteBoxTests::testBufferClass

=============== END NetUtilWhiteBoxTests::testBufferClass (17ms) ===============

=============== START NetUtilWhiteBoxTests::testParseUri

=============== END NetUtilWhiteBoxTests::testParseUri (0ms) ===============

=============== START NetUtilWhiteBoxTests::testParseUriUrl

=============== END NetUtilWhiteBoxTests::testParseUriUrl (0ms) ===============

=============== START NetUtilWhiteBoxTests::testParseUrl

=============== END NetUtilWhiteBoxTests::testParseUrl (0ms) ===============

=============== START WhiteBoxTests::testCOOLProtocolFunctions

=============== END WhiteBoxTests::testCOOLProtocolFunctions (0ms) ===============

=============== START WhiteBoxTests::testSplitting

=============== END WhiteBoxTests::testSplitting (0ms) ===============

=============== START WhiteBoxTests::testMessage

=============== END WhiteBoxTests::testMessage (0ms) ===============

=============== START WhiteBoxTests::testPathPrefixTrimming

=============== END WhiteBoxTests::testPathPrefixTrimming (0ms) ===============

=============== START WhiteBoxTests::testMessageAbbreviation

=============== END WhiteBoxTests::testMessageAbbreviation (0ms) ===============

=============== START WhiteBoxTests::testReplace

=============== END WhiteBoxTests::testReplace (0ms) ===============

=============== START WhiteBoxTests::testReplaceChar

=============== END WhiteBoxTests::testReplaceChar (0ms) ===============

=============== START WhiteBoxTests::testReplaceCharInPlace

=============== END WhiteBoxTests::testReplaceCharInPlace (0ms) ===============

=============== START WhiteBoxTests::testReplaceAllOf

=============== END WhiteBoxTests::testReplaceAllOf (0ms) ===============

=============== START WhiteBoxTests::testRegexListMatcher

=============== END WhiteBoxTests::testRegexListMatcher (0ms) ===============

=============== START WhiteBoxTests::testRegexListMatcher_Init

=============== END WhiteBoxTests::testRegexListMatcher_Init (0ms) ===============

=============== START WhiteBoxTests::testTileDesc

=============== END WhiteBoxTests::testTileDesc (0ms) ===============

=============== START WhiteBoxTests::testTileData

=============== END WhiteBoxTests::testTileData (0ms) ===============

=============== START WhiteBoxTests::testRectanglesIntersect

=============== END WhiteBoxTests::testRectanglesIntersect (0ms) ===============

=============== START WhiteBoxTests::testJson
tst-12961-12961 2025-03-27 18:56:06.374049 +0000 [ unittest ] ERR  Incorrect JSON property [BaseFileName]. Did you mean [basefilename] ? (Levenshtein distance: 0)| common/JsonUtil.hpp:144

=============== END WhiteBoxTests::testJson (0ms) ===============

=============== START WhiteBoxTests::testAnonymization

=============== END WhiteBoxTests::testAnonymization (0ms) ===============

=============== START WhiteBoxTests::testIso8601Time

=============== END WhiteBoxTests::testIso8601Time (5ms) ===============

=============== START WhiteBoxTests::testClockAsString

=============== END WhiteBoxTests::testClockAsString (0ms) ===============

=============== START WhiteBoxTests::testStat

=============== END WhiteBoxTests::testStat (0ms) ===============

=============== START WhiteBoxTests::testStringCompare

=============== END WhiteBoxTests::testStringCompare (0ms) ===============

=============== START WhiteBoxTests::testSafeAtoi

=============== END WhiteBoxTests::testSafeAtoi (0ms) ===============

=============== START WhiteBoxTests::testJsonUtilEscapeJSONValue

=============== END WhiteBoxTests::testJsonUtilEscapeJSONValue (0ms) ===============

=============== START WhiteBoxTests::testStateEnum

=============== END WhiteBoxTests::testStateEnum (0ms) ===============

=============== START WhiteBoxTests::testFindInVector

=============== END WhiteBoxTests::testFindInVector (0ms) ===============

=============== START WhiteBoxTests::testThreadPool

=============== END WhiteBoxTests::testThreadPool (0ms) ===============

=============== START HttpWhiteBoxTests::testStatusLineParserValidComplete

=============== END HttpWhiteBoxTests::testStatusLineParserValidComplete (0ms) ===============

=============== START HttpWhiteBoxTests::testStatusLineParserValidComplete_NoReason

=============== END HttpWhiteBoxTests::testStatusLineParserValidComplete_NoReason (0ms) ===============

=============== START HttpWhiteBoxTests::testStatusLineParserValidIncomplete

=============== END HttpWhiteBoxTests::testStatusLineParserValidIncomplete (0ms) ===============

=============== START HttpWhiteBoxTests::testStatusLineSerialize

=============== END HttpWhiteBoxTests::testStatusLineSerialize (0ms) ===============

=============== START HttpWhiteBoxTests::testHeader

=============== END HttpWhiteBoxTests::testHeader (0ms) ===============

=============== START HttpWhiteBoxTests::testRequestParserValidComplete

=============== END HttpWhiteBoxTests::testRequestParserValidComplete (0ms) ===============

=============== START HttpWhiteBoxTests::testRequestParserValidIncomplete

=============== END HttpWhiteBoxTests::testRequestParserValidIncomplete (0ms) ===============

=============== START HttpWhiteBoxTests::testClipboardIsOwnFormat

=============== END HttpWhiteBoxTests::testClipboardIsOwnFormat (0ms) ===============

=============== START DeltaTests::testRle

=============== END DeltaTests::testRle (0ms) ===============

=============== START DeltaTests::testRleComplex

=============== END DeltaTests::testRleComplex (0ms) ===============

=============== START DeltaTests::testRleRandom

=============== END DeltaTests::testRleRandom (2ms) ===============

=============== START DeltaTests::testRleIdentical

=============== END DeltaTests::testRleIdentical (1ms) ===============

=============== START DeltaTests::testDeltaSequence

=============== END DeltaTests::testDeltaSequence (2ms) ===============

=============== START DeltaTests::testRandomDeltas

=============== END DeltaTests::testRandomDeltas (0ms) ===============

=============== START DeltaTests::testDeltaCopyOutOfBounds

=============== END DeltaTests::testDeltaCopyOutOfBounds (1ms) ===============

=============== START UtilTests::testStringifyHexLine

=============== END UtilTests::testStringifyHexLine (0ms) ===============

=============== START UtilTests::testHexify

=============== END UtilTests::testHexify (0ms) ===============

=============== START UtilTests::testBytesToHex

=============== END UtilTests::testBytesToHex (0ms) ===============

=============== START UtilTests::testNumberToHex

=============== END UtilTests::testNumberToHex (39ms) ===============

=============== START UtilTests::testCharacterConverter

=============== END UtilTests::testCharacterConverter (1ms) ===============

=============== START WopiProofTests::testCapiBlob

=============== END WopiProofTests::testCapiBlob (0ms) ===============

=============== START WopiProofTests::testExistingProof

=============== END WopiProofTests::testExistingProof (0ms) ===============

=============== START WopiProofTests::testOurProof

=============== END WopiProofTests::testOurProof (27ms) ===============

=============== START UriTests::testEncode

=============== END UriTests::testEncode (0ms) ===============

FileServeWhiteBoxTests.cpp:413:Assertion
Test name: FileServeTests::testPreProcessedFileSubstitution
equality assertion failed
- Expected:
&lt;!DOCTYPE html&gt;
&lt;html %UI_RTL_SETTINGS%&gt;&lt;head&gt;&lt;meta http-equiv="Content-Type" content="text/html; charset=UTF-8"&gt;
&lt;title&gt;Online Editor&lt;/title&gt;
&lt;meta charset="utf-8"&gt;
&lt;meta name="viewport" content="width=device-width, initial-scale=1.0 minimum-scale=1.0, maximum-scale=1.0, user-scalable=no"&gt;
&lt;meta name="previewImg" content="data:image/svg+xml;base64,PHN2ZyB4bWxucz0naHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmcnIHZpZXdCb3g9JzAgMCAyMDAgMjAwJz4KICAgPGNpcmNsZSB0cmFuc2Zvcm09J3JvdGF0ZSgwKScgdHJhbnNmb3JtLW9yaWdpbj0nY2VudGVyJyBmaWxsPSdub25lJyBzdHJva2U9JyNCNkI2QjYnIHN0cm9rZS13aWR0aD0nMTUnIHN0cm9rZS1saW5lY2FwPSdyb3VuZCcgc3Ryb2tlLWRhc2hhcnJheT0nMjMwIDEwMDAnIHN0cm9rZS1kYXNob2Zmc2V0PScwJyBjeD0nMTAwJyBjeT0nMTAwJyByPSc3MCc+CiAgICAgPGFuaW1hdGVUcmFuc2Zvcm0KICAgICAgICAgYXR0cmlidXRlTmFtZT0ndHJhbnNmb3JtJwogICAgICAgICB0eXBlPSdyb3RhdGUnCiAgICAgICAgIGZyb209JzAnCiAgICAgICAgIHRvPSczNjAnCiAgICAgICAgIGR1cj0nMicKICAgICAgICAgcmVwZWF0Q291bnQ9J2luZGVmaW5pdGUnPgogICAgICA8L2FuaW1hdGVUcmFuc2Zvcm0+CiAgIDwvY2lyY2xlPgo8L3N2Zz4="&gt;
&lt;meta name="previewSmile" content="data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIGhlaWdodD0iMjRweCIgdmlld0JveD0iMCAtOTYwIDk2MCA5NjAiIHdpZHRoPSIyNHB4IiBmaWxsPSIjNWY2MzY4Ij48cGF0aCBkPSJtNDI0LTI5NiAyODItMjgyLTU2LTU2LTIyNiAyMjYtMTE0LTExNC01NiA1NiAxNzAgMTcwWm01NiAyMTZxLTgzIDAtMTU2LTMxLjVUMTk3LTE5N3EtNTQtNTQtODUuNS0xMjdUODAtNDgwcTAtODMgMzEuNS0xNTZUMTk3LTc2M3E1NC01NCAxMjctODUuNVQ0ODAtODgwcTgzIDAgMTU2IDMxLjVUNzYzLTc2M3E1NCA1NCA4NS41IDEyN1Q4ODAtNDgwcTAgODMtMzEuNSAxNTZUNzYzLTE5N3EtNTQgNTQtMTI3IDg1LjVUNDgwLTgwWm0wLTgwcTEzNCAwIDIyNy05M3Q5My0yMjdxMC0xMzQtOTMtMjI3dC0yMjctOTNxLTEzNCAwLTIyNyA5M3QtOTMgMjI3cTAgMTM0IDkzIDIyN3QyMjcgOTNabTAtMzIwWiIvPjwvc3ZnPg=="&gt;

  &lt;input type="hidden" id="init-welcome-url" value="%WELCOME_URL%" /&gt;
  &lt;input type="hidden" id="init-feedback-url" value="%FEEDBACK_URL%" /&gt;
  &lt;input type="hidden" id="init-buy-product-url" value="" /&gt;
  &lt;input type="hidden" id="init-app-type" value="browser" /&gt;
  &lt;input type="hidden" id="init-css-vars" value="" /&gt;

&lt;input type="hidden" id="init-product-branding-name" value="%PRODUCT_BRANDING_NAME%" /&gt;
&lt;input type="hidden" id="init-product-branding-url" value="%PRODUCT_BRANDING_URL%" /&gt;

&lt;input type="hidden" id="init-uri-prefix" value="%SERVICE_ROOT%/browser/%VERSION%/" /&gt;
&lt;input type="hidden" id="init-branding-name" value="" /&gt;

&lt;link rel="stylesheet" href="%SERVICE_ROOT%/browser/%VERSION%/bundle.css" /&gt;

&lt;!--%BRANDING_CSS%--&gt; &lt;!-- add your logo here --&gt;

&lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/uno-localizations-override.json" type="application/vnd.oftn.l10n+json"/&gt;
   &lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/localizations.json" type="application/vnd.oftn.l10n+json"/&gt;
   &lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/locore-localizations.json" type="application/vnd.oftn.l10n+json"/&gt;
   &lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/help-localizations.json" type="application/vnd.oftn.l10n+json"/&gt;
   &lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/uno-localizations.json" type="application/vnd.oftn.l10n+json"/&gt;
&lt;/head&gt;

  &lt;body&gt;
    &lt;!--The "controls" div holds map controls such as the Zoom button and
        it's separated from the map in order to have the controls on the top
        of the page all the time.

        The "document-container" div is the actual display of the document, is
        what the user sees and it should be no larger than the screen size.

        The "map" div is the actual document and it has the document's size
        and width, this being inside the smaller "document-container" will
        cause the content to overflow, creating scrollbars --&gt;

    &lt;dialog id="content-keeper"&gt;
      &lt;nav class="main-nav" role="navigation"&gt;
        &lt;!-- Mobile menu toggle button (hamburger/x icon) --&gt;
        &lt;input id="main-menu-state" type="checkbox" /&gt;
        &lt;ul id="main-menu" class="sm sm-simple lo-menu readonly"&gt;&lt;/ul&gt;
        &lt;div id="document-titlebar"&gt;
          &lt;div class="document-title"&gt;
            &lt;!-- visuallyhidden: hide it visually but keep it available to screen reader and other assistive technology --&gt;
            &lt;label class="visuallyhidden" for="document-name-input" aria-hidden="false"&gt;Document name&lt;/label&gt;
            &lt;input id="document-name-input" type="text" spellcheck="false" disabled="true" /&gt;
            &lt;div id="document-name-input-loading-bar"&gt;&lt;/div&gt;
            &lt;progress id="document-name-input-progress-bar" class="progress-bar" value="0" max="99"&gt;&lt;/progress&gt;
          &lt;/div&gt;
        &lt;/div&gt;

        &lt;div id="userListHeader"&gt;
          &lt;div id="followingChipBackground"&gt;
            &lt;div id="followingChip"&gt;&lt;/div&gt;
          &lt;/div&gt;
          &lt;div id="userListSummaryBackground"&gt;&lt;button id="userListSummary"&gt;&lt;/button&gt;&lt;/div&gt;
        &lt;/div&gt;
        &lt;div id="closebuttonwrapperseparator"&gt;&lt;/div&gt;
        &lt;div id="closebuttonwrapper"&gt;
          &lt;button class="closebuttonimage" id="closebutton" accesskey="ZC"&gt;&lt;/button&gt;
        &lt;/div&gt;
      &lt;/nav&gt;

      &lt;div id="toolbar-wrapper" role="toolbar" aria-orientation="horizontal"&gt;
          &lt;div id="toolbar-row" class="toolbar-row"&gt;
            &lt;div id="toolbar-logo"&gt;&lt;/div&gt;
            &lt;div id="toolbar-mobile-back" class="editmode-off"&gt;&lt;/div&gt;
            &lt;div class="jsdialog ui-spacer"&gt;&lt;/div&gt;
            &lt;div id="toolbar-up"&gt;&lt;/div&gt;
            &lt;div id="toolbar-hamburger"&gt;
              &lt;label class="main-menu-btn" for="main-menu-state"&gt;
                &lt;span class="main-menu-btn-icon" id="main-menu-btn-icon"&gt;&lt;/span&gt;
              &lt;/label&gt;
            &lt;/div&gt;
          &lt;/div&gt;
        &lt;div id="formulabar-row" class="hidden"&gt;
          &lt;div id="addressInput"&gt;&lt;/div&gt;
          &lt;div id="formulabar"&gt;&lt;/div&gt;
        &lt;/div&gt;
        &lt;progress id="mobile-progress-bar" class="progress-bar" value="0" max="99"&gt;&lt;/progress&gt;
      &lt;/div&gt;

      &lt;input id="insertgraphic" aria-labelledby="menu-insertgraphic" type="file" accept="image/*"&gt;
      &lt;input id="insertmultimedia" aria-labelledby="menu-insertmultimedia" type="file" accept="audio/*, video/*"&gt;
      &lt;input id="selectbackground" aria-labelledby="menu-selectbackground" type="file" accept="image/*"&gt;
    &lt;/dialog&gt;

    &lt;div id="main-document-content"&gt;
      &lt;div id="presentation-controls-wrapper" class="readonly"&gt;
        &lt;div id="slide-sorter"&gt;&lt;/div&gt;
        &lt;div id="presentation-toolbar"&gt;&lt;/div&gt;
      &lt;/div&gt;
      &lt;div id="document-container" class="readonly" dir="ltr"&gt;
        &lt;div id="map"&gt;&lt;/div&gt;
      &lt;/div&gt;
      &lt;div id="sidebar-dock-wrapper"&gt;
        &lt;div id="sidebar-panel"&gt;&lt;/div&gt;
      &lt;/div&gt;
    &lt;/div&gt;

    &lt;div id="spreadsheet-toolbar" class="hidden"&gt;&lt;/div&gt;

    &lt;div id="mobile-edit-button"&gt;
      &lt;div id="mobile-edit-button-image"&gt;&lt;/div&gt;
    &lt;/div&gt;

    &lt;div id="toolbar-down"&gt;&lt;/div&gt;
    &lt;div id="toolbar-search"&gt;&lt;/div&gt;
    &lt;div id="mobile-wizard"&gt;
      &lt;div id="mobile-wizard-tabs"&gt;&lt;/div&gt;
      &lt;table id="mobile-wizard-titlebar" class="mobile-wizard-titlebar" width="100%"&gt;
        &lt;tr&gt;
          &lt;td id="mobile-wizard-back" class="mobile-wizard-back"&gt;&lt;/td&gt;
          &lt;td id="mobile-wizard-title" class="mobile-wizard-title ui-widget"&gt;&lt;/td&gt;
        &lt;/tr&gt;
      &lt;/table&gt;
      &lt;div id="mobile-wizard-content"&gt;&lt;/div&gt;
    &lt;/div&gt;

    &lt;!-- Remove if you don't want the About dialog --&gt;
    &lt;dialog&gt;
      &lt;div id="about-dialog" tabIndex="0"&gt;
        &lt;div id="about-dialog-header"&gt;
          &lt;fig id="integrator-logo"&gt;&lt;/fig&gt;
          &lt;h1 id="product-name"&gt;Collabora Online&lt;/h1&gt;
        &lt;/div&gt;
        &lt;hr/&gt;
        &lt;div id="about-dialog-container"&gt;
          &lt;div id="about-dialog-logos"&gt;
            &lt;fig id="product-logo"&gt;&lt;/fig&gt;
            &lt;fig id="lokit-logo"&gt;&lt;/fig&gt;
          &lt;/div&gt;
          &lt;div id="about-dialog-info-container"&gt;
            &lt;div id="about-dialog-info"&gt;
              &lt;div id="coolwsd-version-label"&gt;&lt;/div&gt;
              &lt;div class="about-dialog-info-div"&gt;&lt;div id="coolwsd-version" dir="ltr"&gt;&lt;/div&gt;&lt;/div&gt;
              &lt;div class="spacer"&gt;&lt;/div&gt;
              &lt;div id="lokit-version-label"&gt;&lt;/div&gt;
              &lt;div class="about-dialog-info-div"&gt;&lt;div id="lokit-version" dir="ltr"&gt;&lt;/div&gt;&lt;/div&gt;
              &lt;div id="served-by"&gt;&lt;span id="served-by-label"&gt;&lt;/span&gt;&nbsp;&lt;span id="os-info"&gt;&lt;/span&gt;&nbsp;&lt;wbr&gt;&lt;span id="coolwsd-id"&gt;&lt;/span&gt;&lt;/div&gt;
              &lt;div id="slow-proxy"&gt;&lt;/div&gt;

              &lt;div id="routeToken"&gt;&lt;/div&gt;
              &lt;div id="timeZone"&gt;&lt;/div&gt;
              &lt;div id="wopi-host-id"&gt;%WOPI_HOST_ID%&lt;/div&gt;
              &lt;p class="about-dialog-info-div"&gt;&lt;span dir="ltr"&gt;Copyright © 2025, nixbld.&lt;/span&gt;&lt;/p&gt;
            &lt;/div&gt;
          &lt;/div&gt;
        &lt;/div&gt;
      &lt;/div&gt;
    &lt;/dialog&gt;

      &lt;input type="hidden" id="initial-variables"
      data-host = "%HOST%"
      data-service-root = "%SERVICE_ROOT%"
      data-hexify-url = "%HEXIFY_URL%"
      data-version-path = "%VERSION%"
      data-access-token = ""
      data-access-token-ttl = ""
      data-access-header = ""
      data-post-message-origin-ext = ""
      data-cool-logging = "%BROWSER_LOGGING%"
      data-coolwsd-version = "%COOLWSD_VERSION%"
      data-enable-welcome-message = "%ENABLE_WELCOME_MSG%"
      data-auto-show-welcome = "%AUTO_SHOW_WELCOME%"
      data-auto-show-feedback = "%AUTO_SHOW_FEEDBACK%"
      data-allow-update-notification = "%ENABLE_UPDATE_NOTIFICATION%"
      data-user-interface-mode = "%USER_INTERFACE_MODE%"
      data-use-integration-theme = "%USE_INTEGRATION_THEME%"
      data-statusbar-save-indicator = "%STATUSBAR_SAVE_INDICATOR%"
      data-enable-macros-execution = "%ENABLE_MACROS_EXECUTION%"
      data-enable-accessibility = "%ENABLE_ACCESSIBILITY%"
      data-out-of-focus-timeout-secs = "%OUT_OF_FOCUS_TIMEOUT_SECS%"
      data-idle-timeout-secs = "%IDLE_TIMEOUT_SECS%"
      data-min-saved-message-timeout-secs = "%MIN_SAVED_MESSAGE_TIMEOUT_SECS%";
      data-protocol-debug = "%PROTOCOL_DEBUG%"
      data-enable-debug = "%ENABLE_DEBUG%"
      data-frame-ancestors = "%FRAME_ANCESTORS%"
      data-socket-proxy = "%SOCKET_PROXY%"
      data-ui-defaults = ""
      data-check-file-info-override = ""
      data-deepl-enabled = "%DEEPL_ENABLED%"
      data-zotero-enabled = "%ZOTERO_ENABLED%"
      data-document-signing-enabled = "%DOCUMENT_SIGNING_ENABLED%"
      data-saved-ui-state = "%SAVED_UI_STATE%"
      data-extra-export-formats = "%EXTRA_EXPORT_FORMATS%"
      data-wasm-enabled = "%WASM_ENABLED%"
      data-indirection-url = "%INDIRECTION_URL%"
      data-geolocation-setup = "%GEOLOCATION_SETUP%"
      data-canvas-slideshow-enabled = "%CANVAS_SLIDESHOW_ENABLED%"
      /&gt;

&lt;script type="text/javascript" src="%SERVICE_ROOT%/browser/%VERSION%/global.js"&gt;&lt;/script&gt;

&lt;script src="%SERVICE_ROOT%/browser/%VERSION%/bundle.js" defer&gt;&lt;/script&gt;

 &lt;!-- logo onclick handler --&gt;
&lt;/body&gt;&lt;/html&gt;

- Actual  :
&lt;!DOCTYPE html&gt;
&lt;html %UI_RTL_SETTINGS%&gt;&lt;head&gt;&lt;meta http-equiv="Content-Type" content="text/html; charset=UTF-8"&gt;
&lt;title&gt;Online Editor&lt;/title&gt;
&lt;meta charset="utf-8"&gt;
&lt;meta name="viewport" content="width=device-width, initial-scale=1.0 minimum-scale=1.0, maximum-scale=1.0, user-scalable=no"&gt;
&lt;meta name="previewImg" content="data:image/svg+xml;base64,PHN2ZyB4bWxucz0naHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmcnIHZpZXdCb3g9JzAgMCAyMDAgMjAwJz4KICAgPGNpcmNsZSB0cmFuc2Zvcm09J3JvdGF0ZSgwKScgdHJhbnNmb3JtLW9yaWdpbj0nY2VudGVyJyBmaWxsPSdub25lJyBzdHJva2U9JyNCNkI2QjYnIHN0cm9rZS13aWR0aD0nMTUnIHN0cm9rZS1saW5lY2FwPSdyb3VuZCcgc3Ryb2tlLWRhc2hhcnJheT0nMjMwIDEwMDAnIHN0cm9rZS1kYXNob2Zmc2V0PScwJyBjeD0nMTAwJyBjeT0nMTAwJyByPSc3MCc+CiAgICAgPGFuaW1hdGVUcmFuc2Zvcm0KICAgICAgICAgYXR0cmlidXRlTmFtZT0ndHJhbnNmb3JtJwogICAgICAgICB0eXBlPSdyb3RhdGUnCiAgICAgICAgIGZyb209JzAnCiAgICAgICAgIHRvPSczNjAnCiAgICAgICAgIGR1cj0nMicKICAgICAgICAgcmVwZWF0Q291bnQ9J2luZGVmaW5pdGUnPgogICAgICA8L2FuaW1hdGVUcmFuc2Zvcm0+CiAgIDwvY2lyY2xlPgo8L3N2Zz4="&gt;
&lt;meta name="previewSmile" content="data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIGhlaWdodD0iMjRweCIgdmlld0JveD0iMCAtOTYwIDk2MCA5NjAiIHdpZHRoPSIyNHB4IiBmaWxsPSIjNWY2MzY4Ij48cGF0aCBkPSJtNDI0LTI5NiAyODItMjgyLTU2LTU2LTIyNiAyMjYtMTE0LTExNC01NiA1NiAxNzAgMTcwWm01NiAyMTZxLTgzIDAtMTU2LTMxLjVUMTk3LTE5N3EtNTQtNTQtODUuNS0xMjdUODAtNDgwcTAtODMgMzEuNS0xNTZUMTk3LTc2M3E1NC01NCAxMjctODUuNVQ0ODAtODgwcTgzIDAgMTU2IDMxLjVUNzYzLTc2M3E1NCA1NCA4NS41IDEyN1Q4ODAtNDgwcTAgODMtMzEuNSAxNTZUNzYzLTE5N3EtNTQgNTQtMTI3IDg1LjVUNDgwLTgwWm0wLTgwcTEzNCAwIDIyNy05M3Q5My0yMjdxMC0xMzQtOTMtMjI3dC0yMjctOTNxLTEzNCAwLTIyNyA5M3QtOTMgMjI3cTAgMTM0IDkzIDIyN3QyMjcgOTNabTAtMzIwWiIvPjwvc3ZnPg=="&gt;

  &lt;input type="hidden" id="init-welcome-url" value="%WELCOME_URL%" /&gt;
  &lt;input type="hidden" id="init-feedback-url" value="%FEEDBACK_URL%" /&gt;
  &lt;input type="hidden" id="init-buy-product-url" value="%BUYPRODUCT_URL%" /&gt;
  &lt;input type="hidden" id="init-app-type" value="browser" /&gt;
  &lt;input type="hidden" id="init-css-vars" value="&lt;!--%CSS_VARIABLES%--&gt;" /&gt;

&lt;input type="hidden" id="init-product-branding-name" value="%PRODUCT_BRANDING_NAME%" /&gt;
&lt;input type="hidden" id="init-product-branding-url" value="%PRODUCT_BRANDING_URL%" /&gt;

&lt;input type="hidden" id="init-uri-prefix" value="%SERVICE_ROOT%/browser/%VERSION%/" /&gt;
&lt;input type="hidden" id="init-branding-name" value="%BRANDING_THEME%" /&gt;

&lt;link rel="stylesheet" href="%SERVICE_ROOT%/browser/%VERSION%/bundle.css" /&gt;

&lt;!--%BRANDING_CSS%--&gt; &lt;!-- add your logo here --&gt;

&lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/uno-localizations-override.json" type="application/vnd.oftn.l10n+json"/&gt;
   &lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/localizations.json" type="application/vnd.oftn.l10n+json"/&gt;
   &lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/locore-localizations.json" type="application/vnd.oftn.l10n+json"/&gt;
   &lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/help-localizations.json" type="application/vnd.oftn.l10n+json"/&gt;
   &lt;link rel="localizations" href="%SERVICE_ROOT%/browser/%VERSION%/l10n/uno-localizations.json" type="application/vnd.oftn.l10n+json"/&gt;
&lt;/head&gt;

  &lt;body&gt;
    &lt;!--The "controls" div holds map controls such as the Zoom button and
        it's separated from the map in order to have the controls on the top
        of the page all the time.

        The "document-container" div is the actual display of the document, is
        what the user sees and it should be no larger than the screen size.

        The "map" div is the actual document and it has the document's size
        and width, this being inside the smaller "document-container" will
        cause the content to overflow, creating scrollbars --&gt;

    &lt;dialog id="content-keeper"&gt;
      &lt;nav class="main-nav" role="navigation"&gt;
        &lt;!-- Mobile menu toggle button (hamburger/x icon) --&gt;
        &lt;input id="main-menu-state" type="checkbox" /&gt;
        &lt;ul id="main-menu" class="sm sm-simple lo-menu readonly"&gt;&lt;/ul&gt;
        &lt;div id="document-titlebar"&gt;
          &lt;div class="document-title"&gt;
            &lt;!-- visuallyhidden: hide it visually but keep it available to screen reader and other assistive technology --&gt;
            &lt;label class="visuallyhidden" for="document-name-input" aria-hidden="false"&gt;Document name&lt;/label&gt;
            &lt;input id="document-name-input" type="text" spellcheck="false" disabled="true" /&gt;
            &lt;div id="document-name-input-loading-bar"&gt;&lt;/div&gt;
            &lt;progress id="document-name-input-progress-bar" class="progress-bar" value="0" max="99"&gt;&lt;/progress&gt;
          &lt;/div&gt;
        &lt;/div&gt;

        &lt;div id="userListHeader"&gt;
          &lt;div id="followingChipBackground"&gt;
            &lt;div id="followingChip"&gt;&lt;/div&gt;
          &lt;/div&gt;
          &lt;div id="userListSummaryBackground"&gt;&lt;button id="userListSummary"&gt;&lt;/button&gt;&lt;/div&gt;
        &lt;/div&gt;
        &lt;div id="closebuttonwrapperseparator"&gt;&lt;/div&gt;
        &lt;div id="closebuttonwrapper"&gt;
          &lt;button class="closebuttonimage" id="closebutton" accesskey="ZC"&gt;&lt;/button&gt;
        &lt;/div&gt;
      &lt;/nav&gt;

      &lt;div id="toolbar-wrapper" role="toolbar" aria-orientation="horizontal"&gt;
          &lt;div id="toolbar-row" class="toolbar-row"&gt;
            &lt;div id="toolbar-logo"&gt;&lt;/div&gt;
            &lt;div id="toolbar-mobile-back" class="editmode-off"&gt;&lt;/div&gt;
            &lt;div class="jsdialog ui-spacer"&gt;&lt;/div&gt;
            &lt;div id="toolbar-up"&gt;&lt;/div&gt;
            &lt;div id="toolbar-hamburger"&gt;
              &lt;label class="main-menu-btn" for="main-menu-state"&gt;
                &lt;span class="main-menu-btn-icon" id="main-menu-btn-icon"&gt;&lt;/span&gt;
              &lt;/label&gt;
            &lt;/div&gt;
          &lt;/div&gt;
        &lt;div id="formulabar-row" class="hidden"&gt;
          &lt;div id="addressInput"&gt;&lt;/div&gt;
          &lt;div id="formulabar"&gt;&lt;/div&gt;
        &lt;/div&gt;
        &lt;progress id="mobile-progress-bar" class="progress-bar" value="0" max="99"&gt;&lt;/progress&gt;
      &lt;/div&gt;

      &lt;input id="insertgraphic" aria-labelledby="menu-insertgraphic" type="file" accept="image/*"&gt;
      &lt;input id="insertmultimedia" aria-labelledby="menu-insertmultimedia" type="file" accept="audio/*, video/*"&gt;
      &lt;input id="selectbackground" aria-labelledby="menu-selectbackground" type="file" accept="image/*"&gt;
    &lt;/dialog&gt;

    &lt;div id="main-document-content"&gt;
      &lt;div id="presentation-controls-wrapper" class="readonly"&gt;
        &lt;div id="slide-sorter"&gt;&lt;/div&gt;
        &lt;div id="presentation-toolbar"&gt;&lt;/div&gt;
      &lt;/div&gt;
      &lt;div id="document-container" class="readonly" dir="ltr"&gt;
        &lt;div id="map"&gt;&lt;/div&gt;
      &lt;/div&gt;
      &lt;div id="sidebar-dock-wrapper"&gt;
        &lt;div id="sidebar-panel"&gt;&lt;/div&gt;
      &lt;/div&gt;
    &lt;/div&gt;

    &lt;div id="spreadsheet-toolbar" class="hidden"&gt;&lt;/div&gt;

    &lt;div id="mobile-edit-button"&gt;
      &lt;div id="mobile-edit-button-image"&gt;&lt;/div&gt;
    &lt;/div&gt;

    &lt;div id="toolbar-down"&gt;&lt;/div&gt;
    &lt;div id="toolbar-search"&gt;&lt;/div&gt;
    &lt;div id="mobile-wizard"&gt;
      &lt;div id="mobile-wizard-tabs"&gt;&lt;/div&gt;
      &lt;table id="mobile-wizard-titlebar" class="mobile-wizard-titlebar" width="100%"&gt;
        &lt;tr&gt;
          &lt;td id="mobile-wizard-back" class="mobile-wizard-back"&gt;&lt;/td&gt;
          &lt;td id="mobile-wizard-title" class="mobile-wizard-title ui-widget"&gt;&lt;/td&gt;
        &lt;/tr&gt;
      &lt;/table&gt;
      &lt;div id="mobile-wizard-content"&gt;&lt;/div&gt;
    &lt;/div&gt;

    &lt;!-- Remove if you don't want the About dialog --&gt;
    &lt;dialog&gt;
      &lt;div id="about-dialog" tabIndex="0"&gt;
        &lt;div id="about-dialog-header"&gt;
          &lt;fig id="integrator-logo"&gt;&lt;/fig&gt;
          &lt;h1 id="product-name"&gt;Collabora Online&lt;/h1&gt;
        &lt;/div&gt;
        &lt;hr/&gt;
        &lt;div id="about-dialog-container"&gt;
          &lt;div id="about-dialog-logos"&gt;
            &lt;fig id="product-logo"&gt;&lt;/fig&gt;
            &lt;fig id="lokit-logo"&gt;&lt;/fig&gt;
          &lt;/div&gt;
          &lt;div id="about-dialog-info-container"&gt;
            &lt;div id="about-dialog-info"&gt;
              &lt;div id="coolwsd-version-label"&gt;&lt;/div&gt;
              &lt;div class="about-dialog-info-div"&gt;&lt;div id="coolwsd-version" dir="ltr"&gt;&lt;/div&gt;&lt;/div&gt;
              &lt;div class="spacer"&gt;&lt;/div&gt;
              &lt;div id="lokit-version-label"&gt;&lt;/div&gt;
              &lt;div class="about-dialog-info-div"&gt;&lt;div id="lokit-version" dir="ltr"&gt;&lt;/div&gt;&lt;/div&gt;
              &lt;div id="served-by"&gt;&lt;span id="served-by-label"&gt;&lt;/span&gt;&nbsp;&lt;span id="os-info"&gt;&lt;/span&gt;&nbsp;&lt;wbr&gt;&lt;span id="coolwsd-id"&gt;&lt;/span&gt;&lt;/div&gt;
              &lt;div id="slow-proxy"&gt;&lt;/div&gt;

              &lt;div id="routeToken"&gt;&lt;/div&gt;
              &lt;div id="timeZone"&gt;&lt;/div&gt;
              &lt;div id="wopi-host-id"&gt;%WOPI_HOST_ID%&lt;/div&gt;
              &lt;p class="about-dialog-info-div"&gt;&lt;span dir="ltr"&gt;Copyright © 2025, nixbld.&lt;/span&gt;&lt;/p&gt;
            &lt;/div&gt;
          &lt;/div&gt;
        &lt;/div&gt;
      &lt;/div&gt;
    &lt;/dialog&gt;

      &lt;input type="hidden" id="initial-variables"
      data-host = "%HOST%"
      data-service-root = "%SERVICE_ROOT%"
      data-hexify-url = "%HEXIFY_URL%"
      data-version-path = "%VERSION%"
      data-access-token = "%ACCESS_TOKEN%"
      data-access-token-ttl = "%ACCESS_TOKEN_TTL%"
      data-access-header = "%ACCESS_HEADER%"
      data-post-message-origin-ext = "%POSTMESSAGE_ORIGIN%"
      data-cool-logging = "%BROWSER_LOGGING%"
      data-coolwsd-version = "%COOLWSD_VERSION%"
      data-enable-welcome-message = "%ENABLE_WELCOME_MSG%"
      data-auto-show-welcome = "%AUTO_SHOW_WELCOME%"
      data-auto-show-feedback = "%AUTO_SHOW_FEEDBACK%"
      data-allow-update-notification = "%ENABLE_UPDATE_NOTIFICATION%"
      data-user-interface-mode = "%USER_INTERFACE_MODE%"
      data-use-integration-theme = "%USE_INTEGRATION_THEME%"
      data-statusbar-save-indicator = "%STATUSBAR_SAVE_INDICATOR%"
      data-enable-macros-execution = "%ENABLE_MACROS_EXECUTION%"
      data-enable-accessibility = "%ENABLE_ACCESSIBILITY%"
      data-out-of-focus-timeout-secs = "%OUT_OF_FOCUS_TIMEOUT_SECS%"
      data-idle-timeout-secs = "%IDLE_TIMEOUT_SECS%"
      data-min-saved-message-timeout-secs = "%MIN_SAVED_MESSAGE_TIMEOUT_SECS%";
      data-protocol-debug = "%PROTOCOL_DEBUG%"
      data-enable-debug = "%ENABLE_DEBUG%"
      data-frame-ancestors = "%FRAME_ANCESTORS%"
      data-socket-proxy = "%SOCKET_PROXY%"
      data-ui-defaults = "%UI_DEFAULTS%"
      data-check-file-info-override = "%CHECK_FILE_INFO_OVERRIDE%"
      data-deepl-enabled = "%DEEPL_ENABLED%"
      data-zotero-enabled = "%ZOTERO_ENABLED%"
      data-document-signing-enabled = "%DOCUMENT_SIGNING_ENABLED%"
      data-saved-ui-state = "%SAVED_UI_STATE%"
      data-extra-export-formats = "%EXTRA_EXPORT_FORMATS%"
      data-wasm-enabled = "%WASM_ENABLED%"
      data-indirection-url = "%INDIRECTION_URL%"
      data-geolocation-setup = "%GEOLOCATION_SETUP%"
      data-canvas-slideshow-enabled = "%CANVAS_SLIDESHOW_ENABLED%"
      /&gt;

&lt;script type="text/javascript" src="%SERVICE_ROOT%/browser/%VERSION%/global.js"&gt;&lt;/script&gt;

&lt;script src="%SERVICE_ROOT%/browser/%VERSION%/bundle.js" defer&gt;&lt;/script&gt;

&lt;!--%BRANDING_JS%--&gt; &lt;!-- logo onclick handler --&gt;
&lt;/body&gt;&lt;/html&gt;

- orig != recon
Failures !!!
Run: 77   Failure total: 1   Failures: 1   Errors: 0

To reproduce the first test failure use:

To debug:

  (cd test; CPPUNIT_TEST_NAME="FileServeTests::testPreProcessedFileSubstitution" gdb --args ../test/unittest)

/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash: line 1: /bin/false: No such file or directory
make[2]: *** [Makefile:3965: all-local] Error 127
make[2]: Leaving directory '/build/source/test'
make[1]: *** [Makefile:7817: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:2153: all] Error 2

</pre>

The `orig != recon` is caued by the following diff somehow
```diff
10c10
< collabora-online>   <input type="hidden" id="init-buy-product-url" value="" />
---
> collabora-online>   <input type="hidden" id="init-buy-product-url" value="%BUYPRODUCT_URL%" />
12c12
< collabora-online>   <input type="hidden" id="init-css-vars" value="" />
---
> collabora-online>   <input type="hidden" id="init-css-vars" value="<!--%CSS_VARIABLES%-->" />
16c16
< collabora-online> <input type="hidden" id="init-branding-name" value="" />
---
> collabora-online> <input type="hidden" id="init-branding-name" value="%BRANDING_THEME%" />
145,148c145,148
< collabora-online>       data-access-token = ""
< collabora-online>       data-access-token-ttl = ""
< collabora-online>       data-access-header = ""
< collabora-online>       data-post-message-origin-ext = ""
---
> collabora-online>       data-access-token = "%ACCESS_TOKEN%"
> collabora-online>       data-access-token-ttl = "%ACCESS_TOKEN_TTL%"
> collabora-online>       data-access-header = "%ACCESS_HEADER%"
> collabora-online>       data-post-message-origin-ext = "%POSTMESSAGE_ORIGIN%"
167,168c167,168
< collabora-online>       data-ui-defaults = ""
< collabora-online>       data-check-file-info-override = ""
---
> collabora-online>       data-ui-defaults = "%UI_DEFAULTS%"
> collabora-online>       data-check-file-info-override = "%CHECK_FILE_INFO_OVERRIDE%"
181c181
< collabora-online>  <!-- logo onclick handler -->
---
> collabora-online> <!--%BRANDING_JS%--> <!-- logo onclick handler -->
182a183,184
> collabora-online> - orig != recon
> collabora-online> Failures !!!

```
---

For future reference, this is the compilation error with the current collabra-online in master (with the mismatched version).
```
collabora-online> kit/ChildSession.cpp: In member function 'bool ChildSession::renderNextSlideLayer(unsigned int, unsigned int, bool&)':
collabora-online> kit/ChildSession.cpp:2201:52: error: no matching function for call to 'lok::Document::renderNextSlideLayer(unsigned char*, bool*, char**)'
collabora-online>  2201 |     done = getLOKitDocument()->renderNextSlideLayer(pixmap.data(), &bIsBitmapLayer, &msg);
collabora-online>       |            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
collabora-online> In file included from kit/Kit.hpp:29,
collabora-online>                  from kit/ChildSession.cpp:14:
collabora-online> /nix/store/ilm40nvxy8crx98zqymy01ggxwcg9xfs-core/include/LibreOfficeKit/LibreOfficeKit.hxx:935:10: note: candidate: 'bool lok::Document::renderNextSlideLayer(unsigned char*, bool*, double*, chcollabora-online> kit/ChildSession.cpp: In member function 'bool ChildSession::renderSlide(const StringVector&)':
collabora-online> kit/ChildSession.cpp:2285:59: error: no matching function for call to 'lok::Document::createSlideRenderer(int&, unsigned int*, unsigned int*, bool&, bool&)'
collabora-online>  2285 |     bool success = getLOKitDocument()->createSlideRenderer(part,
collabora-online>       |                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
collabora-online>  2286 |                                                            &bufferWidth, &bufferHeight,
collabora-online>       |                                                            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
collabora-online>  2287 |                                                            renderBackground, renderMasterPage);
collabora-online>       |                                                            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
collabora-online> /nix/store/ilm40nvxy8crx98zqymy01ggxwcg9xfs-core/include/LibreOfficeKit/LibreOfficeKit.collabora-online> make[2]: *** [Makefile:3389: kit/ChildSession.o] Error 1
collabora-online> make[2]: Leaving directory '/build/source'
collabora-online> make[1]: *** [Makefile:7281: all-recursive] Error 1
collabora-online> make[1]: Leaving directory '/build/source'
collabora-online> make: *** [Makefile:2026: all] Error 2
error: builder for '/nix/store/pnxs39pw2zi6i74dk62xdk9ybhgsqclr-collabora-online-24.04.6-1.drv' failed with exit code 2
```
