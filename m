From: "00y300" <00y300@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs_24.aarch64-darwin
Date: Mon, 07 Jul 2025 16:09:06 +0000
Message-ID: <423244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423244
X-GitHub-Login: 00y300
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

NodeJS 24 fails to build on nix-darwin

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/301571979

### Relevant log output

```console
[1/0/5 built] building nodejs-24.3.0 (buildPhase): [1797/2139] CXX obj/tools/v8_gypfiles/gen/torque-[1/0/5 built] building nodejs-24.3.0 (checkPhase):   ...
error: builder for '/nix/store/y2xlcqv2zmxm05s19rjhavgfclb1hyb2-nodejs-24.3.0.drv' failed with exit code 2;
       last 25 log lines:
       >   ---
       >   duration_ms: 360114.83600
       >   severity: fail
       >   exitcode: -15
       >   stack: |-
       >     timeout
       >   ...
       > not ok 4267 parallel/test-runner-global-setup-watch-mode
       >   ---
       >   duration_ms: 360109.15400
       >   severity: fail
       >   exitcode: -15
       >   stack: |-
       >     timeout
       >   ...
       >
       > Failed tests:
       > out/Release/node --expose-internals --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/test/parallel/test-runner-output.mjs
       > out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/test/parallel/test-tls-get-ca-certificates-system-without-flag.js
       > out/Release/node --use-system-ca --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/test/parallel/test-tls-get-ca-certificates-system.js
       > out/Release/node --expose-internals --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/test/parallel/test-watch-file-shared-dependency.mjs
       > out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/test/sequential/test-watch-mode-watch-flags.mjs
       > out/Release/node --expose-internals --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/test/parallel/test-runner-complex-dependencies.mjs
       > out/Release/node --test-reporter=./test/common/test-error-reporter.js --test-reporter-destination=stdout /private/tmp/nix-build-nodejs-24.3.0.drv-0/node-v24.3.0/test/parallel/test-runner-global-setup-watch-mode.mjs
       > make: *** [Makefile:589: test-ci-js] Error 1
       For full logs, run:
         nix log /nix/store/y2xlcqv2zmxm05s19rjhavgfclb1hyb2-nodejs-24.3.0.drv
error: 1 dependencies of derivation '/nix/store/xg9waa1q62w4w5227ixkghw7as3d7k7h-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/35ym7h1kra7qjw4pfkayqpd44bp89416-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jlxvrj7zc60yql22wgyp56rl09acif85-darwin-system-25.11.e04a388.drv' failed to build
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/gfwa82ddpxsccq89rm4pnm2bk9y4cprp-source`


### Notify maintainers

@aduh95 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/423244
