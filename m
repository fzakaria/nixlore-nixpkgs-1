From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: podman-desktop
Date: Tue, 04 Mar 2025 10:04:23 +0000
Message-ID: <386972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386972
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

I just did a flake update (`sudo nix flake update --flake ~/.config/nixos-config/`) and tried to rebuild the system (`sudo nixos-rebuild switch --flake ~/.config/nixos-config/`), but I get a build failure.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/291782904

### Relevant log output

```console
• Updated input 'home-manager':
    'github:nix-community/home-manager/fcac3d6d88302a5e64f6cb8014ac785e08874c8d?narHash=sha256-AXEgFj3C0YJhu9k1OhbRhiA6FnDr81dQZ65U3DhaWpw%3D' (2025-03-01)
  → 'github:nix-community/home-manager/70fbbf05a5594b0a72124ab211bff1d502c89e3f?narHash=sha256-/JKDMVqq8PIqcGonBVKbKq1SooV3kzGmv%2Bcp3rKAgPA%3D' (2025-03-04)
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/303bd8071377433a2d8f76e684ec773d70c5b642?narHash=sha256-cjbHI%2BzUzK5CPsQZqMhE3npTyYFt9tJ3%2BohcfaOF/WM%3D' (2025-03-01)
  → 'github:nixos/nixpkgs/ba487dbc9d04e0634c64e3b1f0d25839a0a68246?narHash=sha256-WZNlK/KX7Sni0RyqLSqLPbK8k08Kq7H7RijPJbq9KHM%3D' (2025-03-03)
building the system configuration...
warning: download buffer is full; consider increasing the 'download-buffer-size' setting
error: builder for '/nix/store/xaimgq652dglh8rrz2xnf28cpzv3kjvz-podman-desktop-1.16.2.drv' failed with exit code 1;
       last 25 log lines:
       > ✓ 144 modules transformed.
       > dist/extension.js  912.92 kB │ map: 480.95 kB
       > ✓ built in 3.11s
       > Copying files to /build/source/extensions/kubectl-cli/builtin/kubectl-cli.cdix
       > Zipping files to /build/source/extensions/kubectl-cli/kubectl-cli.cdix
       > \\\  • electron-builder  version=25.1.8 os=6.12.17
       >   • loaded configuration  file=/build/source/.electron-builder.config.cjs
       >   • description is missed in the package.json  appPackageFile=/build/source/package.json
       >   • author is missed in the package.json  appPackageFile=/build/source/package.json
       >   • writing effective config  file=dist/builder-effective-config.yaml
       >   • skipped dependencies rebuild  reason=npmRebuild is set to false
       >   • packaging       platform=linux arch=x64 electron=34.2.0 appOutDir=dist/linux-unpacked
       >   • copying Electron  source=/build/source/electron-dist destination=/build/source/dist/linux-unpacked
       >   ⨯ Could not find sentinel in the provided Electron binary, fuses are only supported in Electron 12 and higher  failedTask=build stackTrace=Error: Could not find sentinel in the provided Electron binary, fuses are only supported in Electron 12 and higher
       >     at setFuseWire (/build/source/node_modules/@electron/fuses/src/index.ts:79:13)
       >     at flipFuses (/build/source/node_modules/@electron/fuses/src/index.ts:171:22)
       >     at addElectronFuses (/build/source/.electron-builder.config.cjs:60:3)
       >     at afterPack (/build/source/.electron-builder.config.cjs:129:5)
       >     at Packager.afterPack (/build/source/node_modules/app-builder-lib/src/packager.ts:560:7)
       >     at LinuxPackager.doPack (/build/source/node_modules/app-builder-lib/src/platformPackager.ts:322:5)
       >     at LinuxPackager.pack (/build/source/node_modules/app-builder-lib/src/platformPackager.ts:138:5)
       >     at Packager.doBuild (/build/source/node_modules/app-builder-lib/src/packager.ts:459:9)
       >     at executeFinally (/build/source/node_modules/builder-util/src/promise.ts:12:14)
       >     at Packager.build (/build/source/node_modules/app-builder-lib/src/packager.ts:393:31)
       >     at executeFinally (/build/source/node_modules/builder-util/src/promise.ts:12:14)
       For full logs, run 'nix log /nix/store/xaimgq652dglh8rrz2xnf28cpzv3kjvz-podman-desktop-1.16.2.drv'.
error: 1 dependencies of derivation '/nix/store/cr5hc6jxmgicgas77ck9fb7qgs9hbvxc-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rxqm06cbcss3gay7xrx4cvbq0nhbkr7w-nixos-system-nixos-25.05.20250303.ba487db.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250301.303bd80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/7g9h6nlrx5h1lwqy4ghxvbhb7imm3vcb-source`

### Notify maintainers

@booxter @panda2134 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/386972
