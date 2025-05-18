From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: teams-for-linux-1.12.7
Date: Sun, 18 May 2025 06:47:44 +0000
Message-ID: <408264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408264
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

add teams-for-linux in packages and `nixos-rebuild switch--upgrade`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

i dont known :(

### Relevant log output

```console
patching script interpreter paths in node_modules
Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
  • electron-builder  version=25.1.8 os=6.14.6
  • loaded configuration  file=package.json ("build" field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=33.4.11 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • completed installing native dependencies
  • packaging       platform=linux arch=x64 electron=33.4.11 appOutDir=dist/linux-unpacked
  • copying Electron  source=/build/source/electron-dist destination=/build/source/dist/linux-unpacked
afterPack error:  Error: Could not find sentinel in the provided Electron binary, fuses are only supported in Electron 12 and higher
    at setFuseWire (/build/source/node_modules/@electron/fuses/src/index.ts:79:13)
    at flipFuses (/build/source/node_modules/@electron/fuses/src/index.ts:171:22)
    at afterPack (/build/source/scripts/afterpack.js:25:3)
    at Packager.afterPack (/build/source/node_modules/app-builder-lib/src/packager.ts:560:7)
    at LinuxPackager.doPack (/build/source/node_modules/app-builder-lib/src/platformPackager.ts:322:5)
    at LinuxPackager.pack (/build/source/node_modules/app-builder-lib/src/platformPackager.ts:138:5)
    at Packager.doBuild (/build/source/node_modules/app-builder-lib/src/packager.ts:459:9)
    at executeFinally (/build/source/node_modules/builder-util/src/promise.ts:12:14)
    at Packager.build (/build/source/node_modules/app-builder-lib/src/packager.ts:393:31)
    at executeFinally (/build/source/node_modules/builder-util/src/promise.ts:12:14)
error: builder for '/nix/store/fhg5ql8krhj5daqk9xad2jhfx5x0sqhr-teams-for-linux-1.12.7.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/ahh432mhdcjd1y4j2w5izm8by2g9y54c-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wynxhf8qb3rigmcv93dm3vxy3y5rah39-nixos-system-nixos-hp-24.11.717984.ba8b70ee098b.drv' failed to build
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 24.11 (Vicuna), 24.11.717984.ba8b70ee098b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nix-ld, nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/408264
