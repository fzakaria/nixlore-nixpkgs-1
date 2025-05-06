From: "k-soomro" <k-soomro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yarn-berry: package broken
Date: Tue, 06 May 2025 10:40:04 +0000
Message-ID: <404610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404610
X-GitHub-Login: k-soomro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Installing the package on Mac OS fails with:

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/w1s9yy8kpdb32n646y1m2x8xb4x59m84-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/yxz9nj2r6g4dw2bx6ig1arf1lfmyizcr-berry-3-offline.patch
patching file packages/plugin-essentials/sources/commands/install.ts
patching file packages/plugin-git/sources/GitFetcher.ts
patching file packages/plugin-npm/sources/NpmSemverFetcher.ts
patching file packages/yarnpkg-core/sources/Cache.ts
patching file packages/yarnpkg-core/sources/scriptUtils.ts
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
node:fs:1364
  const result = binding.mkdir(
                         ^

Error: ENOENT: no such file or directory, mkdir '/homeless-shelter/.cache/node/corepack/v1'
�[90m    at mkdirSync (node:fs:1364:26)�[39m
    at getTemporaryFolder (/nix/store/2ribxb3gi87gj4331m6k0ydn0z90zfi7-nodejs-22.14.0/lib/node_modules/�[4mcorepack�[24m/dist/lib/corepack.cjs:21916:27)
    at download (/nix/store/2ribxb3gi87gj4331m6k0ydn0z90zfi7-nodejs-22.14.0/lib/node_modules/�[4mcorepack�[24m/dist/lib/corepack.cjs:22202:21)
    at installVersion (/nix/store/2ribxb3gi87gj4331m6k0ydn0z90zfi7-nodejs-22.14.0/lib/node_modules/�[4mcorepack�[24m/dist/lib/corepack.cjs:22296:61)
    at async Engine.ensurePackageManager (/nix/store/2ribxb3gi87gj4331m6k0ydn0z90zfi7-nodejs-22.14.0/lib/node_modules/�[4mcorepack�[24m/dist/lib/corepack.cjs:22847:32)
    at async Engine.executePackageManagerRequest (/nix/store/2ribxb3gi87gj4331m6k0ydn0z90zfi7-nodejs-22.14.0/lib/node_modules/�[4mcorepack�[24m/dist/lib/corepack.cjs:22958:25)
    at async Object.runMain (/nix/store/2ribxb3gi87gj4331m6k0ydn0z90zfi7-nodejs-22.14.0/lib/node_modules/�[4mcorepack�[24m/dist/lib/corepack.cjs:23648:7) {
  errno: �[33m-2�[39m,
  code: �[32m'ENOENT'�[39m,
  syscall: �[32m'mkdir'�[39m,
  path: �[32m'/homeless-shelter/.cache/node/corepack/v1'�[39m
}

Node.js v22.14.0
```

### Steps to reproduce

Install package `yarn-berry`.

### Expected behaviour

The package should install without any errors.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```shell
unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
these 2 paths will be fetched (0.01 MiB download, 0.10 MiB unpacked):
  /nix/store/payknwvdlscbygd2zm2ci1dqvdcva7wz-DarwinTools-1
  /nix/store/39k3jf9ynmwyfx89mk1bg4x77a390w2w-nix-info
copying path '/nix/store/payknwvdlscbygd2zm2ci1dqvdcva7wz-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/39k3jf9ynmwyfx89mk1bg4x77a390w2w-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.0.0) 2.26.3`
 - nixpkgs: `/nix/store/9239biv46qmqym6njxxzx9d8c957208x-source`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@ryota-ka @pyrox0 @DimitarNestorov

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404610
