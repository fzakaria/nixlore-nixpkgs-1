From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Tue, 01 Apr 2025 07:57:08 +0000
Message-ID: <389363.c2768508366@nixpkgs.nixlore.dev>
In-Reply-To: <389363@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#issuecomment-2768508366
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it is not building in my system:

```
error: builder for '/nix/store/ky8mfwykqf40wjspg5qnkn115rggrm0s-logseq-0.10.9-unstable-2025-03-11.drv' failed with exit code 1;
       last 25 log lines:
       > node_modules/thread-stream/test/ts/transpile.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/sh"
       > node_modules/tmp/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
       > node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
       > node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
       > node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
       > node_modules/yarn-or-npm/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
       > node_modules/yarn-or-npm/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
       > node_modules/yarn-or-npm/bin/index.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/87hsv7pc321h80j7223209nxc8vmabqb-nodejs-22.14.0/bin/node"
       > finished yarnConfigHook
       > /build/source
       > /build/source/packages/amplify /build/source
       > Executing yarnConfigHook
       > Validating consistency between /build/source/packages/amplify/yarn.lock and /nix/store/i8lhxb1fvhnx5j4spxdf7fvzj8mp4p3r-logseq-0.10.9-unstable-2025-03-11-yarn-deps-amplify/yarn.lock
       > yarn config v1.22.22
       > success Set "yarn-offline-mirror" to "/nix/store/i8lhxb1fvhnx5j4spxdf7fvzj8mp4p3r-logseq-0.10.9-unstable-2025-03-11-yarn-deps-amplify".
       > Done in 0.02s.
       > yarn install v1.22.22
       > [1/4] Resolving packages...
       > [2/4] Fetching packages...
       > error EACCES: permission denied, unlink '/nix/store/i8lhxb1fvhnx5j4spxdf7fvzj8mp4p3r-logseq-0.10.9-unstable-2025-03-11-yarn-deps-amplify/lightningcss_linux_arm64_gnu___lightningcss_linux_arm64_gnu_1.19.0.tgz'
       > error EACCES: permission denied, unlink '/nix/store/i8lhxb1fvhnx5j4spxdf7fvzj8mp4p3r-logseq-0.10.9-unstable-2025-03-11-yarn-deps-amplify/lightningcss_linux_arm64_musl___lightningcss_linux_arm64_musl_1.19.0.tgz'
       > error EACCES: permission denied, unlink '/nix/store/i8lhxb1fvhnx5j4spxdf7fvzj8mp4p3r-logseq-0.10.9-unstable-2025-03-11-yarn-deps-amplify/lightningcss_linux_arm_gnueabihf___lightningcss_linux_arm_gnueabihf_1.19.0.tgz'
       > error EACCES: permission denied, unlink '/nix/store/i8lhxb1fvhnx5j4spxdf7fvzj8mp4p3r-logseq-0.10.9-unstable-2025-03-11-yarn-deps-amplify/lightningcss_darwin_x64___lightningcss_darwin_x64_1.19.0.tgz'
       > error Error: EACCES: permission denied, unlink '/nix/store/i8lhxb1fvhnx5j4spxdf7fvzj8mp4p3r-logseq-0.10.9-unstable-2025-03-11-yarn-deps-amplify/_parcel_transformer_js___transformer_js_2.8.3.tgz'
       > info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
       For full logs, run 'nix log /nix/store/ky8mfwykqf40wjspg5qnkn115rggrm0s-logseq-0.10.9-unstable-2025-03-11.drv'.
       note: build failure may have been caused by lack of free disk space
error: 1 dependencies of derivation '/nix/store/r21y085z38vaglbxyaw4b870038d8rbq-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wv2si7w7qkxk9vhfipkrzbg1zznsp2ic-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/msadqpnpaz5ws6qhb91liw5c6c74d8cz-activation-script.drv' failed to build
error: 1 dependencies of derivation '/nix/store/br70hw109aa5rc4dfvx9s7j1r7gacnfm-unit-home-manager-sergio.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jyrpi8ybhms2jv00pwncyd6yysr97vw0-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ah7lv2d1wd552jbyhljz5q0jv7a8552k-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6fbgg34kfrphq95fhfjwb951askc8iyr-nixos-system-icebear-25.05.20250401.b457b39.drv' failed to build
```
