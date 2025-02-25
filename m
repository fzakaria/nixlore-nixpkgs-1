From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shadcn-2.0.3: ERROR: noBrokenSymlinks: found 3 dangling symlinks and 0 reflexive symlinks
Date: Tue, 25 Feb 2025 13:37:14 +0000
Message-ID: <385020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385020
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I notice today this:

```
error: builder for '/nix/store/fnj0v26hf9whaszzfhzb6sqcdr1xv6vp-shadcn-2.0.3.drv' failed with exit code 1;
       last 25 log lines:
       > DTS Build start
       > DTS ⚡️ Build success in 1637ms
       > DTS dist/index.d.ts 20.00 B
       > Running phase: installPhase
       > installPhase completed in 30 seconds
       > Running phase: fixupPhase
       > checking for references to /private/tmp/nix-build-shadcn-2.0.3.drv-0/ in /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3...
       > patching script interpreter paths in /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/tsup: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/nr: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/nu: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/ni: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/na: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/nlx: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/nci: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/tsup-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/nun: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > ERROR: noBrokenSymlinks: the symlink /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/node_modules/.pnpm/node_modules/next-template points to a missing target: /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/templates/next-template
       > ERROR: noBrokenSymlinks: the symlink /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/node_modules/.pnpm/node_modules/shadcn-ui points to a missing target: /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/cli
       > ERROR: noBrokenSymlinks: the symlink /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/node_modules/.pnpm/node_modules/www points to a missing target: /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/apps/www
       > ERROR: noBrokenSymlinks: found 3 dangling symlinks and 0 reflexive symlinks
       For full logs, run:
         nix log /nix/store/fnj0v26hf9whaszzfhzb6sqcdr1xv6vp-shadcn-2.0.3.drv
error: 1 dependencies of derivation '/nix/store/8bqhp60x47dr0hjvp9n4xp9lhfipmw8y-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f2q413ipbzia6cg7c42k2ibwri7jb4mg-darwin-system-25.05.42be12b.drv' failed to build

```

### Steps to reproduce

build shadcn-2.0.3 to darwin machine

### Expected behaviour

shadcn-2.0.3 is build correctly

### Screenshots

_No response_

### Relevant log output

```console
building the system configuration...
warning: Git tree '/Users/assist/Git/IonutNechita/ionutnechita-assist-nix-darwin-config' is dirty
[1/1/5 built, 10 copied (1127.5/1127.5 MiB), 284.5 MiB DL] building shadcn-2.0.3 (fixupPhase): ERROR: noBrokenSymlinks: th
error: builder for '/nix/store/fnj0v26hf9whaszzfhzb6sqcdr1xv6vp-shadcn-2.0.3.drv' failed with exit code 1;
       last 25 log lines:
       > DTS Build start
       > DTS ⚡️ Build success in 1637ms
       > DTS dist/index.d.ts 20.00 B
       > Running phase: installPhase
       > installPhase completed in 30 seconds
       > Running phase: fixupPhase
       > checking for references to /private/tmp/nix-build-shadcn-2.0.3.drv-0/ in /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3...
       > patching script interpreter paths in /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/tsup: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/tsserver: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/nr: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/nu: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/ni: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/na: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/tsc: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/nlx: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/nci: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/tsup-node: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/shadcn/node_modules/.bin/nun: interpreter directive changed from "#!/bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
       > ERROR: noBrokenSymlinks: the symlink /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/node_modules/.pnpm/node_modules/next-template points to a missing target: /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/templates/next-template
       > ERROR: noBrokenSymlinks: the symlink /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/node_modules/.pnpm/node_modules/shadcn-ui points to a missing target: /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/packages/cli
       > ERROR: noBrokenSymlinks: the symlink /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/node_modules/.pnpm/node_modules/www points to a missing target: /nix/store/yfb2k65vq5gn0pp5s763zx49pbljca5f-shadcn-2.0.3/lib/apps/www
       > ERROR: noBrokenSymlinks: found 3 dangling symlinks and 0 reflexive symlinks
       For full logs, run:
         nix log /nix/store/fnj0v26hf9whaszzfhzb6sqcdr1xv6vp-shadcn-2.0.3.drv
error: 1 dependencies of derivation '/nix/store/8bqhp60x47dr0hjvp9n4xp9lhfipmw8y-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f2q413ipbzia6cg7c42k2ibwri7jb4mg-darwin-system-25.05.42be12b.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.26.2`
 - nixpkgs: `/nix/store/4yng3wz3ri8q2g64aysa72j1n3dsa0i2-source`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/385020
