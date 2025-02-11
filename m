From: "ryanseipp" <ryanseipp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eas-cli: Fails to build due to broken symlink
Date: Tue, 11 Feb 2025 19:05:29 +0000
Message-ID: <381253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381253
X-GitHub-Login: ryanseipp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

eas-cli fails to build due to a broken symlink encountered during the install phase.

### Steps to reproduce

```sh
nix run nixpkgs#eas-cli -- --help
```

### Expected behaviour

eas-cli builds

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/x6prs4kaffl6gbf92nvjf754l01xk6az-eas-cli-14.7.1.drv' failed with exit code 1;
       last 25 log lines:
       > success Wrote tarball to "/private/tmp/nix-build-eas-cli-14.7.1.drv-0/tmp.AGwZMEgQi2/yarn-pack.tgz".
       > ✨  Done in 0.52s.
       > yarn install v1.22.22
       > [1/4] 🔍  Resolving packages...
       > [2/4] 🚚  Fetching packages...
       > [3/4] 🔗  Linking dependencies...
       > [4/4] 🔨  Rebuilding all packages...
       > warning Ignored scripts due to flag.
       > ✨  Done in 8.33s.
       > Creating symlink for eas-cli binary
       > Finished yarnInstallHook
       > Running phase: fixupPhase
       > checking for references to /private/tmp/nix-build-eas-cli-14.7.1.drv-0/ in /nix/store/285p5bg1qp7nvgc96nqs4z74sn1s33yw-eas-cli-14.7.1...
       > patching script interpreter paths in /nix/store/285p5bg1qp7nvgc96nqs4z74sn1s33yw-eas-cli-14.7.1
       > /nix/store/285p5bg1qp7nvgc96nqs4z74sn1s33yw-eas-cli-14.7.1/lib/node_modules/eas-cli-root/node_modules/jake/bin/bash_completion.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/bash"
       > /nix/store/285p5bg1qp7nvgc96nqs4z74sn1s33yw-eas-cli-14.7.1/lib/node_modules/eas-cli-root/node_modules/@expo/steps/bin/set-env: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/bash"
       > /nix/store/285p5bg1qp7nvgc96nqs4z74sn1s33yw-eas-cli-14.7.1/lib/node_modules/eas-cli-root/node_modules/@expo/steps/bin/set-output: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/bash"
       > /nix/store/285p5bg1qp7nvgc96nqs4z74sn1s33yw-eas-cli-14.7.1/lib/node_modules/eas-cli-root/node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/sh"
       > /nix/store/285p5bg1qp7nvgc96nqs4z74sn1s33yw-eas-cli-14.7.1/lib/node_modules/eas-cli-root/scripts/bin/run: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/bash"
       > /nix/store/285p5bg1qp7nvgc96nqs4z74sn1s33yw-eas-cli-14.7.1/lib/node_modules/eas-cli-root/scripts/src/updateLocalPlugin.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/bash"
       > /nix/store/285p5bg1qp7nvgc96nqs4z74sn1s33yw-eas-cli-14.7.1/lib/node_modules/eas-cli-root/scripts/src/release.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/bash"
       > /nix/store/285p5bg1qp7nvgc96nqs4z74sn1s33yw-eas-cli-14.7.1/lib/node_modules/eas-cli-root/packages/eas-cli/scripts/pretarball-ci.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/bash"
       > rewriting symlink /nix/store/285p5bg1qp7nvgc96nqs4z74sn1s33yw-eas-cli-14.7.1/bin/eas to be relative to /nix/store/285p5bg1qp7nvgc96nqs4z74sn1s33yw-eas-cli-14.7.1
       > ERROR: noBrokenSymlinks: the symlink /nix/store/285p5bg1qp7nvgc96nqs4z74sn1s33yw-eas-cli-14.7.1/lib/node_modules/eas-cli-root/node_modules/.bin/rimraf points to a missing target /nix/store/285p5bg1qp7nvgc96nqs4z74sn1s33yw-eas-cli-14.7.1/lib/node_modules/eas-cli-root/packages/eas-cli/node_modules/rimraf/dist/esm/bin.mjs
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/x6prs4kaffl6gbf92nvjf754l01xk6az-eas-cli-14.7.1.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`

### Notify maintainers

@zestsystem
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/381253
