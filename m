From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: html-minifier
Date: Mon, 17 Feb 2025 20:36:28 +0000
Message-ID: <382922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382922
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce
```console
$ nix build \
  --expr '
    let
      pkgs = import <nixpkgs> {};
    in
      pkgs.html-minifier
  ' \
  --impure \
  -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/a3a07ac733f5aa4a1b1800d4a4042b65c6a9865f.tar.gz \
  --verbose
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/289822852

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/l9cf1yn6y6ns84z1n14zlg7g4kwplvmr-source
source root is source
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/cv7asjkpvdqfdqa34f8hmff9ggyrc04m-html-minifier-4.0.0-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/cv7asjkpvdqfdqa34f8hmff9ggyrc04m-html-minifier-4.0.0-npm-deps
Installing dependencies
npm warn old lockfile
npm warn old lockfile The package-lock.json file was created with an old version of npm,
npm warn old lockfile so supplemental metadata must be fetched from the registry.
npm warn old lockfile
npm warn old lockfile This is a one-time fix-up, please be patient...
npm warn old lockfile

added 524 packages, and audited 591 packages in 2s

found 0 vulnerabilities
patching script interpreter paths in node_modules
node_modules/JSONStream/bin.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/ajv/scripts/info: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/sh"
node_modules/ajv/scripts/publish-built-version: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
node_modules/browser-pack/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/browser-pack/bin/prepublish.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/browserify-incremental/node_modules/JSONStream/index.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/browserify-incremental/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/coffeescript/bin/cake: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/coffeescript/bin/coffee: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/dateformat/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/deps-sort/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/detective/bin/detective.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/exit/test/fixtures/create-files.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
node_modules/extract-zip/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/fsevents/node_modules/detect-libc/bin/detect-libc.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/fsevents/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/fsevents/node_modules/needle/bin/needle: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/fsevents/node_modules/node-pre-gyp/bin/node-pre-gyp: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/fsevents/node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/fsevents/node_modules/nopt/examples/my-program.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/fsevents/node_modules/rc/cli.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/fsevents/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/fsevents/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/grunt/node_modules/grunt-cli/bin/grunt: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/grunt/node_modules/grunt-cli/completion/bash: interpreter directive changed from "#!/bin/bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
node_modules/grunt/bin/grunt: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/grunt-legacy-util/test/fixtures/exec.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
node_modules/he/bin/he: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/insert-module-globals/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/miller-rabin/bin/miller-rabin: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/module-deps/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/nan/tools/1to2.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/nopt/examples/my-program.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/outpipe/bin/echo.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/qunit/bin/qunit.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/sha.js/bin.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/sshpk/bin/sshpk-conv: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/sshpk/bin/sshpk-sign: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/sshpk/bin/sshpk-verify: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/strip-indent/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/timers-browserify/example/enroll/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
node_modules/undeclared-identifiers/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/uuid/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/watchify/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/browserify/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/browserify/example/multiple_bundles/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
node_modules/browserify/example/source_maps/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/11ciq72n4fdv8rw6wgjgasfv4mjs1jrw-bash-5.2p37/bin/bash"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/phantomjs-prebuilt/bin/phantomjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
rebuilt dependencies successfully
patching script interpreter paths in node_modules
node_modules/atob/bin/atob.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/performance-now/test/scripts/delayed-call.coffee: interpreter directive changed from "#!/usr/bin/env ./node_modules/.bin/coffee" to "./node_modules/.bin/coffee"
node_modules/performance-now/test/scripts/delayed-require.coffee: interpreter directive changed from "#!/usr/bin/env ./node_modules/.bin/coffee" to "./node_modules/.bin/coffee"
node_modules/performance-now/test/scripts/difference.coffee: interpreter directive changed from "#!/usr/bin/env ./node_modules/.bin/coffee" to "./node_modules/.bin/coffee"
node_modules/performance-now/test/scripts/initial-value.coffee: interpreter directive changed from "#!/usr/bin/env ./node_modules/.bin/coffee" to "./node_modules/.bin/coffee"
node_modules/umd/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Executing npmInstallHook
npm warn old lockfile
npm warn old lockfile The package-lock.json file was created with an old version of npm,
npm warn old lockfile so supplemental metadata must be fetched from the registry.
npm warn old lockfile
npm warn old lockfile This is a one-time fix-up, please be patient...
npm warn old lockfile

up to date, audited 12 packages in 800ms

found 0 vulnerabilities
Finished npmInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0
checking for references to /build/ in /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0...
patching script interpreter paths in /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0
/nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/7l1wra7b87yci5dln0hm0k8rwww6f2xj-nodejs-22.14.0/bin/node"
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/uuid points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/uuid/bin/uuid
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/eslint points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/eslint/bin/eslint.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/dateformat points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/dateformat/bin/cli.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/strip-indent points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/strip-indent/cli.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/qunit points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/qunit/bin/qunit.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/semver points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/semver/bin/semver
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/watchify points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/watchify/bin/cmd.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/module-deps points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/module-deps/bin/cmd.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/insert-module-globals points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/insert-module-globals/bin/cmd.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/acorn points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/acorn/bin/acorn
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/sha.js points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/sha.js/bin.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/cake points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/coffeescript/bin/cake
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/miller-rabin points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/miller-rabin/bin/miller-rabin
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/nopt points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/nopt/bin/nopt.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/which points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/which/bin/which
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/deps-sort points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/deps-sort/bin/cmd.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/esvalidate points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/esprima/bin/esvalidate.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/grunt points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/grunt/bin/grunt
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/browser-pack points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/browser-pack/bin/cmd.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/sshpk-verify points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/sshpk/bin/sshpk-verify
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/umd points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/umd/bin/cli.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/js-yaml points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/js-yaml/bin/js-yaml.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/esparse points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/esprima/bin/esparse.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/JSONStream points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/JSONStream/bin.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/mkdirp points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/mkdirp/bin/cmd.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/extract-zip points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/extract-zip/cli.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/detective points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/detective/bin/detective.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/phantomjs points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/phantomjs-prebuilt/bin/phantomjs
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/browserifyinc points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/browserify-incremental/bin/cmd.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/atob points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/atob/bin/atob.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/sshpk-conv points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/sshpk/bin/sshpk-conv
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/sshpk-sign points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/sshpk/bin/sshpk-sign
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/rimraf points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/rimraf/bin.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/coffee points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/coffeescript/bin/coffee
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/undeclared-identifiers points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/undeclared-identifiers/bin.js
ERROR: noBrokenSymlinks: the symlink /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/.bin/browserify points to a missing target: /nix/store/9j4dkxf8ikmgshzw4mfyxhc4h0dbms51-html-minifier-4.0.0/lib/node_modules/html-minifier/node_modules/browserify/bin/cmd.js
ERROR: noBrokenSymlinks: found 36 dangling symlinks and 0 reflexive symlinks
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250104.8f3e1f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/home/<USER>/.nix-defexpr/50-home-manager/nixpkgs`

### Notify maintainers

@chris-martin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/382922
